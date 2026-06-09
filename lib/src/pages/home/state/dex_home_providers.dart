import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/dex_auth_lifecycle.dart';
import '../../../core/chain/evm/evm_account.dart';
import '../../../core/logging/dex_logger.dart';
import '../../../core/result.dart';
import '../../../core/storage/wallet_mnemonic_repository.dart';
import '../../account/data/login_response.dart';
import '../../account/data/wallet_auth_service.dart';
import 'dex_home_state.dart';

const String _debugEvmWalletAddressOverrideKey = 'DEX_DEBUG_EVM_WALLET_ADDRESS';
const String _debugEvmWalletAddressOverrideValue = String.fromEnvironment(
  _debugEvmWalletAddressOverrideKey,
  defaultValue: '',
);

final Provider<WalletMnemonicRepository> walletMnemonicRepositoryProvider =
    Provider<WalletMnemonicRepository>((Ref ref) {
      return KeychainWalletMnemonicRepository();
    });

final Provider<WalletAuthService> walletAuthServiceProvider =
    Provider<WalletAuthService>((Ref ref) {
      return AccountWalletAuthService();
    });

final Provider<String?> debugEvmWalletAddressOverrideProvider =
    Provider<String?>((Ref ref) {
      if (kReleaseMode) {
        return null;
      }
      final String address = _debugEvmWalletAddressOverrideValue.trim();
      if (!EvmAccount.isValidAddress(address)) {
        return null;
      }
      return address;
    });

final NotifierProvider<DexHomeNotifier, DexHomeState> dexHomeNotifierProvider =
    NotifierProvider<DexHomeNotifier, DexHomeState>(DexHomeNotifier.new);

final class DexHomeNotifier extends Notifier<DexHomeState> {
  static const int _maxFailureMessageLength = 240;
  bool _boundAuthLifecycle = false;
  bool _recoveringExpiredSession = false;

  @override
  DexHomeState build() {
    _bindAuthLifecycle();
    return DexHomeState.checking();
  }

  Future<void> bootstrap() async {
    state = DexHomeState.checking();
    try {
      final String? debugEvmWalletAddress = ref.read(
        debugEvmWalletAddressOverrideProvider,
      );
      if (debugEvmWalletAddress != null) {
        state = DexHomeState.ready(evmAddress: debugEvmWalletAddress);
        return;
      }

      await ref.read(walletAuthServiceProvider).loadCachedSession();

      final WalletCredential? credential = await ref
          .read(walletMnemonicRepositoryProvider)
          .readWalletCredential();
      if (credential == null) {
        await ref.read(walletAuthServiceProvider).clearSession();
        state = DexHomeState.walletMissing();
        return;
      }

      await _authenticateCredential(credential);
    } catch (error, stackTrace) {
      DexLogger.logger(
        'home',
      ).severe('Failed to bootstrap local wallet state.', error, stackTrace);
      state = DexHomeState.failureByKey(
        DexHomeFailureKey.localWalletCheckFailed,
      );
    }
  }

  void _bindAuthLifecycle() {
    if (_boundAuthLifecycle) {
      return;
    }
    _boundAuthLifecycle = true;

    final DexAuthLifecycleController authLifecycle =
        DexAuthLifecycleController.instance;
    void listener() {
      if (authLifecycle.status != DexAuthLifecycleStatus.expired) {
        return;
      }
      unawaited(_recoverAfterAuthExpired());
    }

    authLifecycle.addListener(listener);
    ref.onDispose(() {
      authLifecycle.removeListener(listener);
      _boundAuthLifecycle = false;
      _recoveringExpiredSession = false;
    });
  }

  Future<void> _recoverAfterAuthExpired() async {
    if (_recoveringExpiredSession ||
        state.status == DexHomeStatus.checking ||
        state.status == DexHomeStatus.authenticating) {
      return;
    }

    _recoveringExpiredSession = true;
    try {
      await bootstrap();
    } finally {
      _recoveringExpiredSession = false;
    }
  }

  Future<void> saveMnemonic(String mnemonic) async {
    await ref.read(walletMnemonicRepositoryProvider).saveMnemonic(mnemonic);
    await _authenticateCredential(MnemonicWalletCredential(mnemonic));
  }

  Future<void> clearWallet() async {
    await ref.read(walletMnemonicRepositoryProvider).clearMnemonic();
    await ref.read(walletAuthServiceProvider).clearSession();
    state = DexHomeState.walletMissing();
  }

  Future<void> _authenticateCredential(WalletCredential credential) async {
    state = DexHomeState.authenticating();

    final Result<LoginResponse> result = await ref
        .read(walletAuthServiceProvider)
        .authenticate(credential);

    final ({String? evmAddress, String? solanaAddress}) localAddresses =
        await _resolveWalletAddresses(credential);

    if (result case Success<LoginResponse>()) {
      state = DexHomeState.ready(
        evmAddress: localAddresses.evmAddress,
        solanaAddress: localAddresses.solanaAddress,
      );
      return;
    }

    if (result case Failure<LoginResponse>(:final DexFailure failure)) {
      if (_shouldFallbackToLocalMode(failure)) {
        DexLogger.logger('home').warning(
          'Wallet auth unavailable. Fallback to local wallet mode.',
          failure.error,
          failure.stackTrace,
        );
        state = DexHomeState.ready(
          evmAddress: localAddresses.evmAddress,
          solanaAddress: localAddresses.solanaAddress,
        );
        return;
      }

      state = _toDisplayFailureState(failure);
      return;
    }

    state = DexHomeState.failureByKey(DexHomeFailureKey.walletAuthFailedRetry);
  }

  Future<({String? evmAddress, String? solanaAddress})> _resolveWalletAddresses(
    WalletCredential credential,
  ) async {
    String? evmAddress;
    String? solanaAddress;
    try {
      if (credential case MnemonicWalletCredential(:final String mnemonic)) {
        final EvmAccount evmAccount = await EvmAccount.fromMnemonic(mnemonic);
        evmAddress = evmAccount.address;
      }
    } catch (error, stackTrace) {
      DexLogger.logger(
        'home',
      ).warning('Failed to resolve wallet addresses.', error, stackTrace);
    }
    return (
      evmAddress: _normalizeNullable(evmAddress),
      solanaAddress: _normalizeNullable(solanaAddress),
    );
  }

  String? _normalizeNullable(String? value) {
    if (value == null) {
      return null;
    }
    final String normalized = value.trim();
    return normalized.isEmpty ? null : normalized;
  }

  bool _shouldFallbackToLocalMode(DexFailure failure) {
    final Object? error = failure.error;
    if (error is DioException) {
      final int? statusCode = error.response?.statusCode;
      if (statusCode != null && statusCode >= 500) {
        return true;
      }

      return switch (error.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionError => true,
        _ => false,
      };
    }

    final String message = failure.message.toLowerCase();
    return message.contains('error code: 502') ||
        message.contains('timed out') ||
        message.contains('connection') ||
        message.contains('socket');
  }

  DexHomeState _toDisplayFailureState(DexFailure failure) {
    final String? regionBlockedMessage = _readRegionBlockedMessage(failure);
    if (regionBlockedMessage != null) {
      return DexHomeState.failure(regionBlockedMessage);
    }

    if (_hasHtmlMessage(failure.message)) {
      return DexHomeState.failureByKey(
        DexHomeFailureKey.networkRestrictedSwitchNetworkRetry,
      );
    }

    final String? displayMessage = _normalizeDisplayMessage(failure.message);
    if (displayMessage != null) {
      return DexHomeState.failure(displayMessage);
    }

    if (_isRegionBlockedFailure(failure)) {
      return DexHomeState.failureByKey(
        DexHomeFailureKey.networkRestrictedSwitchNetworkRetry,
      );
    }

    return DexHomeState.failureByKey(DexHomeFailureKey.walletAuthFailedRetry);
  }

  String? _readRegionBlockedMessage(DexFailure failure) {
    if (!_isRegionBlockedFailure(failure)) {
      return null;
    }

    final Object? error = failure.error;
    if (error is DioException) {
      final String? responseMessage = _normalizeDisplayMessage(
        _readMessageFromData(error.response?.data),
      );
      if (responseMessage != null) {
        return responseMessage;
      }
    }

    return _normalizeDisplayMessage(failure.message);
  }

  bool _isRegionBlockedFailure(DexFailure failure) {
    final Object? error = failure.error;
    if (error is! DioException) {
      return false;
    }

    return _isRegionBlockedResponse(
      error.response?.statusCode,
      error.response?.data,
    );
  }

  bool _isRegionBlockedResponse(int? statusCode, dynamic data) {
    if (statusCode == 451) {
      return true;
    }

    if (data is! Map<String, dynamic>) {
      return false;
    }

    final String? code = _readNormalizedString(data['code'])?.toLowerCase();
    if (code == 'region_blocked') {
      return true;
    }

    final String? reason = _readNormalizedString(data['reason'])?.toLowerCase();
    return reason == 'geo_restricted';
  }

  String? _readMessageFromData(dynamic data) {
    if (data is Map<String, dynamic>) {
      final dynamic status = data['status'];
      if (status is Map<String, dynamic>) {
        final String? nestedMessage = _readNormalizedString(status['message']);
        if (nestedMessage != null) {
          return nestedMessage;
        }
      }

      return _readNormalizedString(
        data['message'] ?? data['msg'] ?? data['error'],
      );
    }

    return _readNormalizedString(data);
  }

  String? _normalizeDisplayMessage(String? value) {
    final String? trimmed = _readNormalizedString(value);
    if (trimmed == null) {
      return null;
    }

    final String normalized = trimmed.replaceAll(RegExp(r'\s+'), ' ');
    if (_looksLikeHtml(normalized)) {
      return null;
    }

    if (normalized.length <= _maxFailureMessageLength) {
      return normalized;
    }

    final String truncated = normalized.substring(0, _maxFailureMessageLength);
    return '$truncated...';
  }

  String? _readNormalizedString(dynamic value) {
    if (value is! String) {
      return null;
    }

    final String normalized = value.trim();
    return normalized.isEmpty ? null : normalized;
  }

  bool _hasHtmlMessage(String? message) {
    final String? normalized = _readNormalizedString(message);
    if (normalized == null) {
      return false;
    }
    return _looksLikeHtml(normalized);
  }

  bool _looksLikeHtml(String message) {
    final String lowerCase = message.toLowerCase();
    return lowerCase.contains('<!doctype html') ||
        lowerCase.contains('<html') ||
        lowerCase.contains('<body') ||
        lowerCase.contains('</');
  }
}
