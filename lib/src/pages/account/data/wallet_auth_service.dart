import 'dart:async';

import '../../../core/auth/dex_auth_lifecycle.dart';
import '../../../core/errors/dex_exception.dart';
import '../../../core/http/http_client.dart';
import '../../../core/http/http_config.dart';
import '../../../core/result.dart';
import '../../../core/storage/auth_session_repository.dart';
import '../../../core/storage/wallet_mnemonic_repository.dart';
import 'account_api.dart';
import 'login_response.dart';

/// Authenticates local wallet credentials with backend account APIs.
abstract interface class WalletAuthService {
  Future<void> loadCachedSession();

  Future<Result<LoginResponse>> authenticate(WalletCredential credential);

  Future<void> clearSession();
}

final class AccountWalletAuthService implements WalletAuthService {
  AccountWalletAuthService({AccountApi? api}) : _api = api ?? AccountApi() {
    _configureHttp();
  }

  final AccountApi _api;

  static bool _configured = false;
  static String _accessToken = '';
  static String _refreshToken = '';

  @override
  Future<void> loadCachedSession() async {
    final DexAuthSession session = await AuthSessionRepository.ensureLoaded();
    _accessToken = session.accessToken;
    _refreshToken = session.refreshToken;
    final DexAuthLifecycleController authLifecycle =
        DexAuthLifecycleController.instance;
    if (session.hasAccessToken || session.hasRefreshToken) {
      authLifecycle.markAuthenticated();
    } else if (authLifecycle.status != DexAuthLifecycleStatus.expired) {
      authLifecycle.markIdle();
    }
    _configureHttp();
  }

  @override
  Future<Result<LoginResponse>> authenticate(
    WalletCredential credential,
  ) async {
    _configureHttp();
    final Result<LoginResponse> result;
    try {
      result = await switch (credential) {
        MnemonicWalletCredential(:final String mnemonic) =>
          _api.loginOrRegisterWithMnemonic(mnemonic),
      };
    } on Object catch (error, stackTrace) {
      final String message = error is DexException
          ? error.message
          : 'Wallet authentication failed.';
      return Failure<LoginResponse>(
        DexFailure(message, error: error, stackTrace: stackTrace),
      );
    }

    if (result case Success<LoginResponse>(:final LoginResponse value)) {
      final String? accessToken = _normalizeNullable(value.accessToken);
      final String? refreshToken = _normalizeNullable(value.refreshToken);
      if (accessToken == null || refreshToken == null) {
        return const Failure<LoginResponse>(
          DexFailure('Authentication succeeded without session tokens.'),
        );
      }

      final LoginResponse normalized = LoginResponse(
        accessToken: accessToken,
        refreshToken: refreshToken,
        expiresIn: value.expiresIn,
        walletId: _normalizeNullable(value.walletId),
        address: _normalizeNullable(value.address),
      );
      await AuthSessionRepository.saveLoginResponse(normalized);
      _accessToken = accessToken;
      _refreshToken = refreshToken;
      DexAuthLifecycleController.instance.markAuthenticated();
      return Success<LoginResponse>(normalized);
    }
    return result;
  }

  @override
  Future<void> clearSession() async {
    _accessToken = '';
    _refreshToken = '';
    await AuthSessionRepository.clear();
    DexAuthLifecycleController.instance.markIdle();
  }

  void _configureHttp() {
    if (_configured) {
      return;
    }
    HttpClient.configure(
      HttpConfig(
        accessTokenProvider: () => _accessToken,
        refreshTokenProvider: () => _refreshToken,
        onAuthRefreshing: () {
          DexAuthLifecycleController.instance.markRefreshing();
        },
        onTokenUpdated: (String accessToken, String refreshToken) {
          _accessToken = accessToken;
          _refreshToken = refreshToken;
          DexAuthLifecycleController.instance.markAuthenticated();
          unawaited(
            AuthSessionRepository.saveTokens(accessToken, refreshToken),
          );
        },
        onAuthExpired: () {
          _accessToken = '';
          _refreshToken = '';
          DexAuthLifecycleController.instance.markExpired();
          unawaited(AuthSessionRepository.clear());
        },
      ),
    );
    _configured = true;
  }

  String? _normalizeNullable(String? value) {
    if (value == null) {
      return null;
    }
    final String normalized = value.trim();
    return normalized.isEmpty ? null : normalized;
  }
}
