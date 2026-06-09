import 'dart:convert';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../chain/crypto/mnemonic.dart';
import '../errors/dex_exception.dart';
import '../logging/dex_logger.dart';
import 'keychain.dart';
import 'mnemonic_cipher.dart';

part 'wallet_mnemonic_repository.freezed.dart';

/// Represents locally stored wallet material.
@Freezed(toStringOverride: false)
sealed class WalletCredential with _$WalletCredential {
  const WalletCredential._();

  const factory WalletCredential.mnemonic(String mnemonic) =
      MnemonicWalletCredential;

  @override
  String toString() {
    return switch (this) {
      MnemonicWalletCredential() =>
        'WalletCredential.mnemonic(mnemonic: [REDACTED])',
    };
  }
}

/// Stores and loads local wallet credentials.
abstract interface class WalletMnemonicRepository {
  /// Persists a mnemonic phrase in secure storage.
  Future<void> saveMnemonic(String mnemonic);

  /// Returns a locally stored wallet credential, or `null` when absent.
  Future<WalletCredential?> readWalletCredential();

  /// Returns the stored mnemonic phrase, or `null` when absent.
  Future<String?> readMnemonic();

  /// Deletes the locally stored wallet credential.
  Future<void> clearMnemonic();
}

/// String key-value storage for wallet secrets.
abstract interface class WalletSecretStore {
  Future<void> write(String key, String value);

  Future<String?> read(String key);

  Future<void> delete(String key);
}

/// Wallet secret store backed by platform secure storage.
final class KeychainWalletSecretStore implements WalletSecretStore {
  const KeychainWalletSecretStore();

  @override
  Future<void> write(String key, String value) {
    return Keychain.write(key, value);
  }

  @override
  Future<String?> read(String key) {
    return Keychain.read(key);
  }

  @override
  Future<void> delete(String key) {
    return Keychain.delete(key);
  }
}

/// Keychain-backed wallet credential repository.
final class KeychainWalletMnemonicRepository
    implements WalletMnemonicRepository {
  KeychainWalletMnemonicRepository({
    WalletSecretStore? secretStore,
    MnemonicCipher? cipher,
  }) : _secretStore = secretStore ?? const KeychainWalletSecretStore(),
       _cipher = cipher ?? MnemonicCipher();

  static const String _mnemonicKey = 'dex.wallet.primary.mnemonic.encrypted.v1';
  static const String _dekKey = 'dex.wallet.primary.mnemonic.dek.v1';
  static final Logger _logger = DexLogger.logger('wallet_mnemonic_repository');

  final WalletSecretStore _secretStore;
  final MnemonicCipher _cipher;

  @override
  Future<void> saveMnemonic(String mnemonic) async {
    final String normalized = _normalizeMnemonic(mnemonic);
    if (!validateMnemonic(normalized)) {
      throw const DexException('Invalid mnemonic phrase.');
    }
    final Uint8List dek = await _loadOrCreateDek();
    final String encrypted = _cipher.encrypt(
      mnemonic: normalized,
      dek: dek,
      keyId: _dekKey,
      aad: _mnemonicKey,
    );
    await _secretStore.write(_mnemonicKey, encrypted);
  }

  @override
  Future<WalletCredential?> readWalletCredential() async {
    final String? mnemonic = await _readValidMnemonic();
    if (mnemonic != null) {
      return MnemonicWalletCredential(mnemonic);
    }
    return null;
  }

  @override
  Future<String?> readMnemonic() async {
    final WalletCredential? credential = await readWalletCredential();
    if (credential case MnemonicWalletCredential(:final String mnemonic)) {
      return mnemonic;
    }
    return null;
  }

  @override
  Future<void> clearMnemonic() async {
    await Future.wait(<Future<void>>[
      _secretStore.delete(_mnemonicKey),
      _secretStore.delete(_dekKey),
    ]);
  }

  Future<String?> _readValidMnemonic() async {
    final String? stored = await _secretStore.read(_mnemonicKey);
    if (stored == null || stored.trim().isEmpty) {
      return null;
    }

    final Uint8List? dek = await _readDek();
    if (dek == null) {
      _logger.warning('Stored mnemonic exists but encryption key is missing.');
      return null;
    }

    final String decrypted;
    try {
      decrypted = _cipher.decrypt(
        payloadJson: stored,
        dek: dek,
        expectedKeyId: _dekKey,
        aad: _mnemonicKey,
      );
    } on Object catch (error, stackTrace) {
      _logger.warning('Failed to decrypt stored mnemonic.', error, stackTrace);
      return null;
    }

    final String normalized = _normalizeMnemonic(decrypted);
    if (!validateMnemonic(normalized)) {
      _logger.warning('Decrypted mnemonic is invalid.');
      return null;
    }
    return normalized;
  }

  Future<Uint8List> _loadOrCreateDek() async {
    final Uint8List? existing = await _readDek();
    if (existing != null) {
      return existing;
    }

    final Uint8List dek = DartSecureRandomBytes().nextBytes(
      MnemonicCipher.dekLength,
    );
    await _secretStore.write(_dekKey, base64Encode(dek));
    return dek;
  }

  Future<Uint8List?> _readDek() async {
    final String? value = await _secretStore.read(_dekKey);
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    try {
      final Uint8List dek = base64Decode(value);
      if (dek.length != MnemonicCipher.dekLength) {
        _logger.warning('Stored mnemonic encryption key has invalid length.');
        return null;
      }
      return dek;
    } on FormatException catch (error, stackTrace) {
      _logger.warning(
        'Stored mnemonic encryption key is not valid base64.',
        error,
        stackTrace,
      );
      return null;
    }
  }

  String _normalizeMnemonic(String value) {
    return value.trim().split(RegExp(r'\s+')).join(' ');
  }
}
