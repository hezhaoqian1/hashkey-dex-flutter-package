import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/solana/solana_account.dart';
import 'package:dex/src/core/errors/dex_exception.dart';

void main() {
  test('SolanaAccount is temporarily unsupported', () async {
    expect(SolanaAccount.isValidAddress('anything'), isFalse);

    await expectLater(
      SolanaAccount.fromMnemonic(
        'abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon abandon about',
      ),
      throwsA(isA<DexException>()),
    );
  });
}
