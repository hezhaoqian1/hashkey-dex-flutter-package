import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:pointycastle/export.dart';

import '../errors/dex_exception.dart';

/// Encrypts and decrypts mnemonic phrases with the local encrypted payload
/// format.
final class MnemonicCipher {
  MnemonicCipher({SecureRandomBytes? randomBytes})
    : _randomBytes = randomBytes ?? DartSecureRandomBytes();

  static const int dekLength = 32;
  static const int nonceLength = 12;
  static const int tagLengthBits = 128;
  static const String algorithm = 'AES-256-GCM';

  final SecureRandomBytes _randomBytes;

  String encrypt({
    required String mnemonic,
    required Uint8List dek,
    required String keyId,
    required String aad,
  }) {
    _validateDek(dek);

    final Uint8List nonce = _randomBytes.nextBytes(nonceLength);
    final Uint8List cipherText = _process(
      forEncryption: true,
      dek: dek,
      nonce: nonce,
      aad: utf8.encode(aad),
      input: utf8.encode(mnemonic),
    );

    return MnemonicEncryptedPayload(
      keyId: keyId,
      nonce: base64Encode(nonce),
      cipherText: base64Encode(cipherText),
    ).encode();
  }

  String decrypt({
    required String payloadJson,
    required Uint8List dek,
    required String expectedKeyId,
    required String aad,
  }) {
    _validateDek(dek);

    final MnemonicEncryptedPayload payload = MnemonicEncryptedPayload.decode(
      payloadJson,
    );
    if (payload.keyId != expectedKeyId) {
      throw const DexException('Mnemonic encryption key mismatch.');
    }

    final Uint8List nonce = _decodeBase64(payload.nonce, 'nonce');
    if (nonce.length != nonceLength) {
      throw const DexException('Invalid mnemonic encryption nonce.');
    }

    final Uint8List cipherText = _decodeBase64(
      payload.cipherText,
      'ciphertext',
    );
    final Uint8List plainText = _process(
      forEncryption: false,
      dek: dek,
      nonce: nonce,
      aad: utf8.encode(aad),
      input: cipherText,
    );
    return utf8.decode(plainText);
  }

  Uint8List _process({
    required bool forEncryption,
    required Uint8List dek,
    required Uint8List nonce,
    required List<int> aad,
    required List<int> input,
  }) {
    try {
      final GCMBlockCipher cipher = GCMBlockCipher(AESEngine())
        ..init(
          forEncryption,
          AEADParameters(
            KeyParameter(dek),
            tagLengthBits,
            nonce,
            Uint8List.fromList(aad),
          ),
        );
      return cipher.process(Uint8List.fromList(input));
    } catch (error, stackTrace) {
      throw DexException(
        'Mnemonic encryption operation failed.',
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  Uint8List _decodeBase64(String value, String fieldName) {
    try {
      return base64Decode(value);
    } on FormatException catch (error, stackTrace) {
      throw DexException(
        'Invalid mnemonic encryption $fieldName.',
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  void _validateDek(Uint8List dek) {
    if (dek.length != dekLength) {
      throw const DexException('Invalid mnemonic encryption key.');
    }
  }
}

/// JSON payload stored for an encrypted mnemonic.
final class MnemonicEncryptedPayload {
  const MnemonicEncryptedPayload({
    required this.keyId,
    required this.nonce,
    required this.cipherText,
  });

  static const int version = 1;

  final String keyId;
  final String nonce;
  final String cipherText;

  String encode() {
    return jsonEncode(<String, Object>{
      'version': version,
      'algorithm': MnemonicCipher.algorithm,
      'key_id': keyId,
      'nonce': nonce,
      'ciphertext': cipherText,
    });
  }

  static MnemonicEncryptedPayload decode(String value) {
    try {
      final Object? decoded = jsonDecode(value);
      if (decoded is! Map<String, dynamic>) {
        throw const DexException('Invalid mnemonic encryption payload.');
      }

      final Object? versionValue = decoded['version'];
      final Object? algorithm = decoded['algorithm'];
      final Object? keyId = decoded['key_id'];
      final Object? nonce = decoded['nonce'];
      final Object? cipherText = decoded['ciphertext'];
      if (versionValue != version ||
          algorithm != MnemonicCipher.algorithm ||
          keyId is! String ||
          keyId.trim().isEmpty ||
          nonce is! String ||
          nonce.trim().isEmpty ||
          cipherText is! String ||
          cipherText.trim().isEmpty) {
        throw const DexException('Invalid mnemonic encryption payload.');
      }

      return MnemonicEncryptedPayload(
        keyId: keyId,
        nonce: nonce,
        cipherText: cipherText,
      );
    } on FormatException catch (error, stackTrace) {
      throw DexException(
        'Invalid mnemonic encryption payload.',
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }
}

/// Source of cryptographically secure random bytes.
abstract interface class SecureRandomBytes {
  Uint8List nextBytes(int length);
}

/// Random byte source backed by [Random.secure].
final class DartSecureRandomBytes implements SecureRandomBytes {
  DartSecureRandomBytes({Random? random}) : _random = random ?? Random.secure();

  final Random _random;

  @override
  Uint8List nextBytes(int length) {
    return Uint8List.fromList(
      List<int>.generate(length, (_) => _random.nextInt(256)),
    );
  }
}
