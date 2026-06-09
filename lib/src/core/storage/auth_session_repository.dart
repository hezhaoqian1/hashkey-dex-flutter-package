import 'package:freezed_annotation/freezed_annotation.dart';

import '../logging/dex_logger.dart';
import '../../pages/account/data/login_response.dart';
import 'keychain.dart';

part 'auth_session_repository.freezed.dart';

/// Represents locally cached auth session values.
@freezed
abstract class DexAuthSession with _$DexAuthSession {
  const DexAuthSession._();

  const factory DexAuthSession({
    required String accessToken,
    required String refreshToken,
    String? walletId,
    String? address,
    int? expiresIn,
  }) = _DexAuthSession;

  bool get hasAccessToken => accessToken.isNotEmpty;

  bool get hasRefreshToken => refreshToken.isNotEmpty;
}

/// Keychain-backed auth session persistence.
final class AuthSessionRepository {
  AuthSessionRepository._();

  static const String _accessTokenKey = 'dex.auth.access_token.v1';
  static const String _refreshTokenKey = 'dex.auth.refresh_token.v1';
  static const String _walletIdKey = 'dex.auth.wallet_id.v1';
  static const String _addressKey = 'dex.auth.address.v1';
  static const String _expiresInKey = 'dex.auth.expires_in.v1';

  static final _logger = DexLogger.logger('auth_session_repository');
  static const DexAuthSession _emptySession = DexAuthSession(
    accessToken: '',
    refreshToken: '',
  );
  static DexAuthSession _cachedSession = _emptySession;
  static bool _hasLoadedSession = false;
  static Future<DexAuthSession>? _pendingRead;

  static DexAuthSession get cachedSession => _cachedSession;

  static Future<DexAuthSession> read() async {
    final String accessToken = await Keychain.read(_accessTokenKey) ?? '';
    final String refreshToken = await Keychain.read(_refreshTokenKey) ?? '';
    final String? walletId = await Keychain.read(_walletIdKey);
    final String? address = await Keychain.read(_addressKey);
    final String? expiresInRaw = await Keychain.read(_expiresInKey);
    final int? expiresIn = int.tryParse(expiresInRaw ?? '');

    final DexAuthSession session = DexAuthSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      walletId: _normalizeNullable(walletId),
      address: _normalizeNullable(address),
      expiresIn: expiresIn,
    );
    _cachedSession = session;
    _hasLoadedSession = true;
    return session;
  }

  static Future<DexAuthSession> ensureLoaded() async {
    if (_hasLoadedSession) {
      return _cachedSession;
    }
    final Future<DexAuthSession>? pendingRead = _pendingRead;
    if (pendingRead != null) {
      return pendingRead;
    }
    final Future<DexAuthSession> readFuture = read();
    _pendingRead = readFuture;
    try {
      return await readFuture;
    } finally {
      _pendingRead = null;
    }
  }

  static Future<void> saveLoginResponse(LoginResponse response) async {
    final DexAuthSession current = _cachedSession;
    _cachedSession = DexAuthSession(
      accessToken: _normalizeNullable(response.accessToken) ?? '',
      refreshToken: _normalizeNullable(response.refreshToken) ?? '',
      walletId: _normalizeNullable(response.walletId),
      address: _normalizeNullable(response.address),
      expiresIn: response.expiresIn ?? current.expiresIn,
    );
    _hasLoadedSession = true;
    await _writeIfPresent(_accessTokenKey, response.accessToken);
    await _writeIfPresent(_refreshTokenKey, response.refreshToken);
    await _writeIfPresent(_walletIdKey, response.walletId);
    await _writeIfPresent(_addressKey, response.address);
    final int? expiresIn = response.expiresIn;
    if (expiresIn == null) {
      await Keychain.delete(_expiresInKey);
    } else {
      await Keychain.write(_expiresInKey, expiresIn.toString());
    }
  }

  static Future<void> saveTokens(
    String accessToken,
    String refreshToken,
  ) async {
    _cachedSession = DexAuthSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      walletId: _cachedSession.walletId,
      address: _cachedSession.address,
      expiresIn: _cachedSession.expiresIn,
    );
    _hasLoadedSession = true;
    await _writeIfPresent(_accessTokenKey, accessToken);
    await _writeIfPresent(_refreshTokenKey, refreshToken);
  }

  static Future<void> clear() async {
    _cachedSession = _emptySession;
    _hasLoadedSession = true;
    try {
      await Future.wait(<Future<void>>[
        Keychain.delete(_accessTokenKey),
        Keychain.delete(_refreshTokenKey),
        Keychain.delete(_walletIdKey),
        Keychain.delete(_addressKey),
        Keychain.delete(_expiresInKey),
      ]);
    } catch (error, stackTrace) {
      _logger.warning('Failed to clear auth session', error, stackTrace);
    }
  }

  static Future<void> _writeIfPresent(String key, String? value) async {
    final String? normalized = _normalizeNullable(value);
    if (normalized == null) {
      await Keychain.delete(key);
      return;
    }
    await Keychain.write(key, normalized);
  }

  static String? _normalizeNullable(String? value) {
    if (value == null) {
      return null;
    }
    final String normalized = value.trim();
    return normalized.isEmpty ? null : normalized;
  }
}
