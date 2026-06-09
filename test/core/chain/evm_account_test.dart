import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/chain/evm/evm_account.dart';
import 'package:dex/src/core/chain/evm/evm_chain.dart';

void main() {
  const String mnemonic =
      'abandon abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon about';

  test('EvmAccount derives deterministic address from mnemonic', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(
      mnemonic,
      chain: EvmChainRegistry.hskMainnet,
    );

    expect(account.address, '0x9858EfFD232B4033E47d90003D41EC34EcaEda94');
    expect(account.privateKeyHex, hasLength(66));
    expect(account.privateKeyHex, startsWith('0x'));
  });

  test('EvmAccount signs personal messages', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(mnemonic);
    final String signature = await account.signPersonalMessage(
      '${account.address}\n1700000000000',
    );

    expect(signature, startsWith('0x'));
    expect(signature, hasLength(132));
  });

  test('EvmAccount validates address and private key', () {
    expect(
      EvmAccount.isValidAddress('0x9858EfFD232B4033E47d90003D41EC34EcaEda94'),
      isTrue,
    );
    expect(EvmAccount.isValidAddress('invalid-address'), isFalse);

    expect(
      EvmAccount.isValidPrivateKeyHex(
        '0x1ab42cc412b618bdea3a599e3c9bae199ebf030895b039e9db1e30dafb12b727',
      ),
      isTrue,
    );
    expect(EvmAccount.isValidPrivateKeyHex('123456'), isFalse);
  });
}
