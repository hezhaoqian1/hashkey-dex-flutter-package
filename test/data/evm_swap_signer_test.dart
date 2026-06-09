import 'package:flutter_test/flutter_test.dart';
import 'package:web3dart/web3dart.dart';

import 'package:dex/src/core/chain/evm/evm_account.dart';
import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/errors/dex_exception.dart';
import 'package:dex/src/pages/swap/data/evm_swap_api.dart';
import 'package:dex/src/pages/swap/data/evm_swap_signer.dart';

void main() {
  test('DefaultEvmSwapTransactionSigner signs legacy payloads', () async {
    final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
    const EvmSwapPayload payload = EvmSwapPayload(
      to: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
      data: '0x414bf389',
      value: '0',
      fromAddress: '0x9858effd232b4033e47d90003d41ec34ecaeda94',
      gasLimit: '74300',
      gasPriceWei: '1000252',
      nonce: '14',
      chainId: '177',
    );

    final EvmSignedSwapTransaction signed =
        await const DefaultEvmSwapTransactionSigner().signSwapTransaction(
          account: account,
          chain: EvmChainRegistry.hskMainnet,
          payload: payload,
        );

    expect(signed.signedTransaction, startsWith('0xf8'));
    expect(signed.txHash, startsWith('0x'));
    expect(signed.txHash, hasLength(66));
    expect(
      signed.txHash,
      bytesToHex(
        keccak256(hexToBytes(signed.signedTransaction)),
        include0x: true,
        padToEvenLength: true,
      ),
    );
  });

  test(
    'DefaultEvmSwapTransactionSigner rejects wrong wallet payloads',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      const EvmSwapPayload payload = EvmSwapPayload(
        to: '0x2c16f75b95cf1390c328ab70e2cee7f4b80bd8f3',
        data: '0x414bf389',
        value: '0',
        fromAddress: '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
        gasLimit: '74300',
        gasPriceWei: '1000252',
        nonce: '14',
        chainId: '177',
      );

      await expectLater(
        () => const DefaultEvmSwapTransactionSigner().signSwapTransaction(
          account: account,
          chain: EvmChainRegistry.hskMainnet,
          payload: payload,
        ),
        throwsA(isA<DexException>()),
      );
    },
  );
}

const String _validMnemonic =
    'abandon abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon about';
