import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logging/logging.dart';

import '../logging/dex_logger.dart';

/// Reads and writes sensitive values with platform secure storage.
final class Keychain {
  Keychain._();

  static final Logger _logger = DexLogger.logger('keychain');

  static const AndroidOptions _defaultAndroidOptions = AndroidOptions();

  static const IOSOptions _defaultIosOptions = IOSOptions(
    accessibility: KeychainAccessibility.unlocked_this_device,
    synchronizable: false,
  );

  static final FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: _defaultAndroidOptions,
    iOptions: _defaultIosOptions,
  );

  /// Persists a value under [key].
  static Future<void> write(
    String key,
    String value, {
    IOSOptions? iOptions,
    AndroidOptions? aOptions,
  }) async {
    await _storage.write(
      key: key,
      value: value,
      iOptions: iOptions,
      aOptions: aOptions,
    );
  }

  /// Reads a secure value by [key].
  ///
  /// Returns `null` when the key is missing or when the platform read fails.
  static Future<String?> read(
    String key, {
    IOSOptions? iOptions,
    AndroidOptions? aOptions,
  }) async {
    try {
      return await _storage.read(
        key: key,
        iOptions: iOptions,
        aOptions: aOptions,
      );
    } catch (error, stackTrace) {
      _logger.severe(
        'Failed to read key "$key" from secure storage.',
        error,
        stackTrace,
      );
      return null;
    }
  }

  /// Deletes a secure value by [key].
  ///
  /// Also deletes the same key with legacy iOS accessibility options.
  static Future<void> delete(
    String key, {
    IOSOptions? iOptions,
    AndroidOptions? aOptions,
  }) async {
    await _storage.delete(key: key, iOptions: iOptions, aOptions: aOptions);
    await _deleteLegacyUnlockedKey(key, aOptions: aOptions);
  }

  static Future<void> _deleteLegacyUnlockedKey(
    String key, {
    AndroidOptions? aOptions,
  }) async {
    try {
      await _storage.delete(
        key: key,
        iOptions: const IOSOptions(
          accessibility: KeychainAccessibility.unlocked,
          synchronizable: false,
        ),
        aOptions: aOptions,
      );
    } catch (error, stackTrace) {
      _logger.warning(
        'Failed to delete legacy iOS key "$key".',
        error,
        stackTrace,
      );
    }
  }
}
