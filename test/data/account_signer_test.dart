import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/pages/account/data/account_signer.dart';

void main() {
  const String testMnemonic =
      'abandon abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon about';

  test('AccountSigner creates HashKey EVM login request', () async {
    final request = await AccountSigner.signWithMnemonic(
      testMnemonic,
      timestampMs: 1700000000000,
    );

    expect(request.address, startsWith('0x'));
    expect(request.msg, contains(request.address!));
    expect(request.msg, contains('Chain: hashkey'));
    expect(request.msg, contains('Chain ID: 177'));
    expect(request.msg, endsWith('1700000000000'));
    expect(request.signature, startsWith('0x'));
    expect(request.chain, 'hashkey');
  });

  test('AccountSigner forwards register id', () async {
    final request = await AccountSigner.signWithMnemonic(
      testMnemonic,
      registerId: 'register-1',
      timestampMs: 1700000000000,
    );

    expect(request.registerId, 'register-1');
  });

  test('AccountSigner rejects invalid mnemonic', () async {
    await expectLater(
      AccountSigner.signWithMnemonic(testMnemonic, timestampMs: 1700000000000),
      completes,
    );
    await expectLater(
      AccountSigner.signWithMnemonic('invalid mnemonic'),
      throwsA(isA<FormatException>()),
    );
  });
}
