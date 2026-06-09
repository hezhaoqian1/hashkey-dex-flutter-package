import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/storage/mnemonic_cipher.dart';
import 'package:dex/src/core/storage/wallet_mnemonic_repository.dart';

void main() {
  const String mnemonic =
      'abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon abandon about';
  const String encryptedMnemonicKey =
      'dex.wallet.primary.mnemonic.encrypted.v1';
  const String dekKey = 'dex.wallet.primary.mnemonic.dek.v1';

  test('WalletCredential.toString redacts mnemonic text', () {
    const WalletCredential credential = WalletCredential.mnemonic(mnemonic);

    final String description = credential.toString();

    expect(description, isNot(contains(mnemonic)));
    expect(description, 'WalletCredential.mnemonic(mnemonic: [REDACTED])');
  });

  test(
    'saveMnemonic stores encrypted payload and reads normalized mnemonic',
    () async {
      final _FakeWalletSecretStore store = _FakeWalletSecretStore();
      final KeychainWalletMnemonicRepository repository = _repositoryWith(
        store,
      );

      await repository.saveMnemonic('  $mnemonic  ');

      final String? encrypted = store.values[encryptedMnemonicKey];
      expect(encrypted, isNotNull);
      expect(encrypted, isNot(contains(mnemonic)));
      expect(store.values[dekKey], isNotNull);

      final WalletCredential? credential = await repository
          .readWalletCredential();

      expect(
        credential,
        isA<MnemonicWalletCredential>().having(
          (value) => value.mnemonic,
          'mnemonic',
          mnemonic,
        ),
      );
    },
  );

  test('saveMnemonic generates a different ciphertext each time', () async {
    final _FakeWalletSecretStore store = _FakeWalletSecretStore();
    final KeychainWalletMnemonicRepository repository = _repositoryWith(store);

    await repository.saveMnemonic(mnemonic);
    final String firstPayload = store.values[encryptedMnemonicKey]!;

    await repository.saveMnemonic(mnemonic);
    final String secondPayload = store.values[encryptedMnemonicKey]!;

    expect(secondPayload, isNot(firstPayload));
  });

  test(
    'readWalletCredential returns null when ciphertext is tampered',
    () async {
      final _FakeWalletSecretStore store = _FakeWalletSecretStore();
      final KeychainWalletMnemonicRepository repository = _repositoryWith(
        store,
      );

      await repository.saveMnemonic(mnemonic);
      final Map<String, dynamic> payload =
          jsonDecode(store.values[encryptedMnemonicKey]!)
              as Map<String, dynamic>;
      payload['ciphertext'] = base64Encode(<int>[1, 2, 3, 4]);
      store.values[encryptedMnemonicKey] = jsonEncode(payload);

      expect(await repository.readWalletCredential(), isNull);
    },
  );

  test('readWalletCredential returns null when DEK is missing', () async {
    final _FakeWalletSecretStore store = _FakeWalletSecretStore();
    final KeychainWalletMnemonicRepository repository = _repositoryWith(store);

    await repository.saveMnemonic(mnemonic);
    store.values.remove(dekKey);

    expect(await repository.readWalletCredential(), isNull);
  });

  test('clearMnemonic deletes encrypted payload and DEK', () async {
    final _FakeWalletSecretStore store = _FakeWalletSecretStore();
    final KeychainWalletMnemonicRepository repository = _repositoryWith(store);

    await repository.saveMnemonic(mnemonic);
    await repository.clearMnemonic();

    expect(store.values[encryptedMnemonicKey], isNull);
    expect(store.values[dekKey], isNull);
  });

  test('saveMnemonic rejects invalid mnemonic without writing', () async {
    final _FakeWalletSecretStore store = _FakeWalletSecretStore();
    final KeychainWalletMnemonicRepository repository = _repositoryWith(store);

    expect(
      () => repository.saveMnemonic('not a valid mnemonic'),
      throwsA(isA<Exception>()),
    );
    expect(store.values, isEmpty);
  });
}

KeychainWalletMnemonicRepository _repositoryWith(_FakeWalletSecretStore store) {
  return KeychainWalletMnemonicRepository(
    secretStore: store,
    cipher: MnemonicCipher(randomBytes: _CountingRandomBytes()),
  );
}

final class _FakeWalletSecretStore implements WalletSecretStore {
  _FakeWalletSecretStore([Map<String, String>? initialValues])
    : values = <String, String>{...?initialValues};

  final Map<String, String> values;

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<String?> read(String key) async {
    return values[key];
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

final class _CountingRandomBytes implements SecureRandomBytes {
  int _counter = 0;

  @override
  Uint8List nextBytes(int length) {
    final int offset = _counter++;
    return Uint8List.fromList(
      List<int>.generate(length, (int index) => (offset + index) & 0xff),
    );
  }
}
