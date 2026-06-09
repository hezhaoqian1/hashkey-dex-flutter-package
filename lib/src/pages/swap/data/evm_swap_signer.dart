import 'dart:typed_data';

import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import '../../../core/chain/evm/evm_account.dart';
import '../../../core/chain/evm/evm_chain.dart';
import '../../../core/errors/dex_exception.dart';
import 'evm_swap_api.dart';

/// Result of signing a backend-built EVM swap transaction.
final class EvmSignedSwapTransaction {
  const EvmSignedSwapTransaction({
    required this.signedTransaction,
    required this.txHash,
  });

  final String signedTransaction;
  final String txHash;
}

/// Signs EVM swap payloads with a local account.
abstract interface class EvmSwapTransactionSigner {
  Future<EvmSignedSwapTransaction> signSwapTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapPayload payload,
  });
}

/// Default signer for HashKey/EVM swap transactions.
final class DefaultEvmSwapTransactionSigner
    implements EvmSwapTransactionSigner {
  const DefaultEvmSwapTransactionSigner();

  @override
  Future<EvmSignedSwapTransaction> signSwapTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapPayload payload,
  }) async {
    final Transaction transaction = _buildTransaction(
      account: account,
      chain: chain,
      payload: payload,
    );
    final EthPrivateKey credentials = EthPrivateKey.fromHex(
      account.privateKeyHex,
    );
    final Uint8List signed = signTransactionRaw(
      transaction,
      credentials,
      chainId: chain.chainId,
    );
    final Uint8List signedTransaction = transaction.isEIP1559
        ? prependTransactionType(0x02, signed)
        : signed;
    final String signedHex = bytesToHex(
      signedTransaction,
      include0x: true,
      padToEvenLength: true,
    );
    final String txHash = bytesToHex(
      keccak256(signedTransaction),
      include0x: true,
      padToEvenLength: true,
    );
    return EvmSignedSwapTransaction(
      signedTransaction: signedHex,
      txHash: txHash,
    );
  }

  Transaction _buildTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmSwapPayload payload,
  }) {
    final int? gasLimit = _parseNullableInt(
      payload.gasLimit,
      fieldName: 'gasLimit',
    );
    final int? nonce = _parseNullableInt(payload.nonce, fieldName: 'nonce');
    if (gasLimit == null || nonce == null) {
      throw const DexException('Swap transaction gas and nonce are required.');
    }

    final String requestedFrom = payload.fromAddress?.trim() ?? '';
    if (requestedFrom.isNotEmpty &&
        requestedFrom.toLowerCase() != account.address.toLowerCase()) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    final int? payloadChainId = _parseNullableInt(
      payload.chainId,
      fieldName: 'chainId',
    );
    if (payloadChainId != null && payloadChainId != chain.chainId) {
      throw const DexException('Swap transaction chain mismatch.');
    }

    final BigInt valueWei = _parseBigInt(payload.value, fieldName: 'value');
    final BigInt? gasPriceWei = _parseNullableBigInt(payload.gasPriceWei);
    final BigInt? maxFeePerGasWei = _readNullablePayloadBigInt(
      payload,
      'maxFeePerGas',
    );
    final BigInt? maxPriorityFeePerGasWei = _readNullablePayloadBigInt(
      payload,
      'maxPriorityFeePerGas',
    );
    if (maxFeePerGasWei == null && maxPriorityFeePerGasWei != null ||
        maxFeePerGasWei != null && maxPriorityFeePerGasWei == null) {
      throw const DexException(
        'Swap transaction EIP-1559 fees are incomplete.',
      );
    }
    if (gasPriceWei == null && maxFeePerGasWei == null) {
      throw const DexException('Swap transaction gas price is required.');
    }

    return Transaction(
      from: account.ethereumAddress,
      to: _parseAddress(payload.to),
      value: EtherAmount.inWei(valueWei),
      data: _parseHexBytes(payload.data, fieldName: 'data'),
      nonce: nonce,
      maxGas: gasLimit,
      gasPrice: maxFeePerGasWei == null && maxPriorityFeePerGasWei == null
          ? _toNullableWei(gasPriceWei)
          : null,
      maxFeePerGas: _toNullableWei(maxFeePerGasWei),
      maxPriorityFeePerGas: _toNullableWei(maxPriorityFeePerGasWei),
    );
  }

  EthereumAddress _parseAddress(String value) {
    if (!EvmAccount.isValidAddress(value)) {
      throw const DexException('Invalid swap transaction recipient.');
    }
    return EthereumAddress.fromHex(value.trim());
  }

  Uint8List _parseHexBytes(String value, {required String fieldName}) {
    final String normalized = value.trim();
    if (normalized.isEmpty) {
      return Uint8List(0);
    }
    try {
      return hexToBytes(normalized);
    } catch (_) {
      throw DexException('Invalid swap transaction $fieldName.');
    }
  }

  EtherAmount? _toNullableWei(BigInt? value) {
    if (value == null) {
      return null;
    }
    return EtherAmount.inWei(value);
  }

  BigInt? _readNullablePayloadBigInt(EvmSwapPayload payload, String key) {
    return _parseNullableBigInt(payload.rawPayload[key]);
  }

  BigInt _parseBigInt(Object? value, {required String fieldName}) {
    final BigInt? parsed = _parseNullableBigInt(value);
    if (parsed == null) {
      throw DexException('Invalid swap transaction $fieldName.');
    }
    return parsed;
  }

  BigInt? _parseNullableBigInt(Object? value) {
    if (value == null) {
      return null;
    }
    if (value is BigInt) {
      return value;
    }
    if (value is int) {
      return BigInt.from(value);
    }
    if (value is num) {
      return BigInt.from(value.toInt());
    }
    if (value is String) {
      final String normalized = value.trim();
      if (normalized.isEmpty) {
        return null;
      }
      try {
        if (normalized.startsWith('0x') || normalized.startsWith('0X')) {
          return BigInt.parse(normalized.substring(2), radix: 16);
        }
        return BigInt.parse(normalized);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  int? _parseNullableInt(Object? value, {required String fieldName}) {
    final BigInt? parsed = _parseNullableBigInt(value);
    if (parsed == null) {
      return null;
    }
    if (parsed < BigInt.zero || parsed > BigInt.from(0x7fffffff)) {
      throw DexException('Swap transaction $fieldName is too large.');
    }
    return parsed.toInt();
  }
}
