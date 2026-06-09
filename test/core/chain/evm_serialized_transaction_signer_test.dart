import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import 'package:dex/src/core/chain/evm/evm_account.dart';
import 'package:dex/src/core/chain/evm/evm_chain.dart';
import 'package:dex/src/core/chain/evm/evm_serialized_transaction_signer.dart';
import 'package:dex/src/core/errors/dex_exception.dart';

void main() {
  test(
    'DefaultEvmSerializedTransactionSigner signs unsigned legacy tx',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final Transaction transaction = Transaction(
        from: account.ethereumAddress,
        to: EthereumAddress.fromHex(
          '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
        ),
        value: EtherAmount.inWei(BigInt.from(250000000000000000)),
        gasPrice: EtherAmount.inWei(BigInt.from(1000000000)),
        maxGas: 21000,
        nonce: 7,
        data: hexToBytes('0x'),
      );
      final String unsignedTransaction = bytesToHex(
        transaction.getUnsignedSerialized(
          chainId: EvmChainRegistry.hskMainnet.chainId,
        ),
        include0x: true,
        padToEvenLength: true,
      );

      final String signed = await const DefaultEvmSerializedTransactionSigner()
          .signSerializedTransaction(
            account: account,
            chain: EvmChainRegistry.hskMainnet,
            serializedTransaction: unsignedTransaction,
            encoding: 'hex',
          );

      expect(signed, startsWith('0xf8'));
      expect(signed, isNot(unsignedTransaction));
      expect(keccak256(hexToBytes(signed)), hasLength(32));
    },
  );

  test(
    'DefaultEvmSerializedTransactionSigner rejects wrong chain tx',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);
      final Transaction transaction = Transaction(
        to: EthereumAddress.fromHex(
          '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
        ),
        value: EtherAmount.inWei(BigInt.one),
        gasPrice: EtherAmount.inWei(BigInt.one),
        maxGas: 21000,
        nonce: 1,
        data: hexToBytes('0x'),
      );
      final String unsignedTransaction = bytesToHex(
        transaction.getUnsignedSerialized(chainId: 1),
        include0x: true,
        padToEvenLength: true,
      );

      await expectLater(
        () => const DefaultEvmSerializedTransactionSigner()
            .signSerializedTransaction(
              account: account,
              chain: EvmChainRegistry.hskMainnet,
              serializedTransaction: unsignedTransaction,
              encoding: 'hex',
            ),
        throwsA(isA<DexException>()),
      );
    },
  );

  test(
    'DefaultEvmSerializedTransactionSigner uses metadata fallback',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);

      final String signed = await const DefaultEvmSerializedTransactionSigner()
          .signSerializedTransaction(
            account: account,
            chain: EvmChainRegistry.hskMainnet,
            serializedTransaction: '0xzz',
            encoding: 'hex',
            metadata: <String, dynamic>{
              'to': '0xC882b111A75C0c657fC507C04FbFcD2cC984F071',
              'value': '1',
              'data': '0x',
              'nonce': 1,
              'gasLimit': 21000,
              'gasPriceWei': '1000000000',
            },
          );

      expect(signed, startsWith('0xf8'));
    },
  );

  test(
    'DefaultEvmSerializedTransactionSigner signs HashKey build response',
    () async {
      final EvmAccount account = await EvmAccount.fromMnemonic(_validMnemonic);

      final String signed = await const DefaultEvmSerializedTransactionSigner()
          .signSerializedTransaction(
            account: account,
            chain: EvmChainRegistry.hskMainnet,
            serializedTransaction:
                '0xeb01830f433c82520894d47f09708e00834f00a6ba63df5cc272935302a88806f0507a91c58c008081b18080',
            encoding: 'hex',
            metadata: <String, dynamic>{
              'chain_id': 177,
              'gas_limit': 21000,
              'gas_price_wei': '1000252',
              'nonce': 1,
              'to': '0xd47f09708e00834f00a6ba63df5cc272935302a8',
              'transfer_kind': 'native',
              'tx_type': 'legacy',
              'value_wei': '499988046000000000',
            },
          );

      expect(signed, startsWith('0xf8'));
      expect(signed, isNot(contains('806f0507a91c58c008081b18080')));
      final _LegacyTransactionFields fields = _decodeLegacyTransaction(signed);
      expect(fields.gasPriceWei, BigInt.parse('1000252'));
      expect(fields.gasLimit, BigInt.from(21000));
      expect(fields.valueWei, BigInt.parse('499988046000000000'));
      expect(
        fields.valueWei + fields.gasPriceWei * fields.gasLimit,
        BigInt.parse('499988067005292000'),
      );
    },
  );
}

const String _validMnemonic =
    'abandon abandon abandon abandon abandon abandon abandon '
    'abandon abandon abandon abandon about';

_LegacyTransactionFields _decodeLegacyTransaction(String transaction) {
  final List<Object?> fields = _decodeRlpList(hexToBytes(transaction));
  return _LegacyTransactionFields(
    gasPriceWei: _rlpBigInt(fields[1]),
    gasLimit: _rlpBigInt(fields[2]),
    valueWei: _rlpBigInt(fields[4]),
  );
}

List<Object?> _decodeRlpList(List<int> bytes) {
  final (_RlpValue value, int offset) = _decodeRlp(bytes, 0);
  expect(offset, bytes.length);
  return value.asList;
}

(_RlpValue, int) _decodeRlp(List<int> bytes, int offset) {
  final int prefix = bytes[offset];
  if (prefix <= 0x7f) {
    return (_RlpValue.bytes(<int>[prefix]), offset + 1);
  }
  if (prefix <= 0xb7) {
    final int length = prefix - 0x80;
    final int start = offset + 1;
    return (
      _RlpValue.bytes(bytes.sublist(start, start + length)),
      start + length,
    );
  }
  if (prefix <= 0xbf) {
    final int lengthOfLength = prefix - 0xb7;
    final int length = _readLength(
      bytes,
      offset + 1,
      offset + 1 + lengthOfLength,
    );
    final int start = offset + 1 + lengthOfLength;
    return (
      _RlpValue.bytes(bytes.sublist(start, start + length)),
      start + length,
    );
  }
  if (prefix <= 0xf7) {
    final int length = prefix - 0xc0;
    return (
      _decodeRlpItems(bytes, offset + 1, offset + 1 + length),
      offset + 1 + length,
    );
  }
  final int lengthOfLength = prefix - 0xf7;
  final int length = _readLength(
    bytes,
    offset + 1,
    offset + 1 + lengthOfLength,
  );
  final int start = offset + 1 + lengthOfLength;
  return (_decodeRlpItems(bytes, start, start + length), start + length);
}

_RlpValue _decodeRlpItems(List<int> bytes, int start, int end) {
  int offset = start;
  final List<Object?> items = <Object?>[];
  while (offset < end) {
    final (_RlpValue item, int nextOffset) = _decodeRlp(bytes, offset);
    items.add(item.value);
    offset = nextOffset;
  }
  return _RlpValue.list(items);
}

int _readLength(List<int> bytes, int start, int end) {
  return bytes
      .sublist(start, end)
      .fold<int>(0, (int value, int byte) => (value << 8) + byte);
}

BigInt _rlpBigInt(Object? value) {
  final List<int> bytes = value as List<int>;
  return bytes.isEmpty
      ? BigInt.zero
      : bytesToUnsignedInt(Uint8List.fromList(bytes));
}

final class _LegacyTransactionFields {
  const _LegacyTransactionFields({
    required this.gasPriceWei,
    required this.gasLimit,
    required this.valueWei,
  });

  final BigInt gasPriceWei;
  final BigInt gasLimit;
  final BigInt valueWei;
}

final class _RlpValue {
  const _RlpValue.bytes(this.value);

  const _RlpValue.list(this.value);

  final Object? value;

  List<Object?> get asList => value as List<Object?>;
}
