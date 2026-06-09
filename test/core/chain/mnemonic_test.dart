import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/crypto/mnemonic.dart';

void main() {
  test('generateMnemonic creates a valid phrase', () {
    final String mnemonic = generateMnemonic();
    expect(validateMnemonic(mnemonic), isTrue);
  });

  test('mnemonicToSeed returns 64 bytes', () {
    const String mnemonic =
        'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about';
    final seed = mnemonicToSeed(mnemonic);
    expect(seed.length, 64);
  });

  test('validateMnemonic rejects invalid phrase', () {
    expect(validateMnemonic('not a valid mnemonic'), isFalse);
  });
}
