import 'dart:convert';
import 'dart:typed_data';

import 'package:wallet/wallet.dart';
import 'package:web3dart/web3dart.dart';

import '../../errors/dex_exception.dart';
import 'evm_account.dart';
import 'evm_chain.dart';

String _normalizeEncoding(String encoding) {
  final String normalized = encoding.trim().toLowerCase();
  if (normalized.isEmpty || normalized == 'hex') {
    return 'hex';
  }
  if (normalized == 'base64') {
    return normalized;
  }
  throw DexException('Unsupported EVM transaction encoding: $encoding');
}

String _encodeTransaction(Uint8List value, {required String encoding}) {
  return switch (encoding) {
    'base64' => base64Encode(value),
    'hex' => bytesToHex(value, include0x: true, padToEvenLength: true),
    _ => throw DexException('Unsupported EVM transaction encoding: $encoding'),
  };
}

bool _sameAddress(EthereumAddress address, String expectedAddress) {
  return address.eip55With0x.toLowerCase() == expectedAddress.toLowerCase();
}

/// Signs backend-built EVM transactions with the local wallet.
abstract interface class EvmSerializedTransactionSigner {
  Future<String> signSerializedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String serializedTransaction,
    required String encoding,
    Map<String, dynamic>? metadata,
  });

  Future<String> signUnsignedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmUnsignedTransaction unsignedTransaction,
    required String encoding,
  });
}

/// Decodes backend-built EVM unsigned transaction payloads.
abstract interface class EvmUnsignedTransactionDecoder {
  EvmUnsignedTransaction decodeSerializedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String serializedTransaction,
    required String encoding,
    Map<String, dynamic>? metadata,
  });
}

/// Parsed unsigned EVM transaction used for intent validation before signing.
final class EvmUnsignedTransaction {
  EvmUnsignedTransaction({
    required this.transaction,
    required this.from,
    required this.to,
    required this.valueWei,
    required Uint8List data,
    this.chainId,
  }) : data = Uint8List.fromList(data);

  final Transaction transaction;
  final EthereumAddress from;
  final EthereumAddress? to;
  final BigInt valueWei;
  final Uint8List data;
  final int? chainId;
}

/// Default signer for encoded HashKey/EVM transactions.
final class DefaultEvmSerializedTransactionSigner
    implements EvmSerializedTransactionSigner {
  const DefaultEvmSerializedTransactionSigner();

  static const DefaultEvmUnsignedTransactionDecoder _decoder =
      DefaultEvmUnsignedTransactionDecoder();

  @override
  Future<String> signSerializedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String serializedTransaction,
    required String encoding,
    Map<String, dynamic>? metadata,
  }) async {
    final EvmUnsignedTransaction unsignedTransaction = _decoder
        .decodeSerializedTransaction(
          account: account,
          chain: chain,
          serializedTransaction: serializedTransaction,
          encoding: encoding,
          metadata: metadata,
        );
    return signUnsignedTransaction(
      account: account,
      chain: chain,
      unsignedTransaction: unsignedTransaction,
      encoding: encoding,
    );
  }

  @override
  Future<String> signUnsignedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required EvmUnsignedTransaction unsignedTransaction,
    required String encoding,
  }) async {
    final String normalizedEncoding = _normalizeEncoding(encoding);
    if (!_sameAddress(unsignedTransaction.from, account.address)) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }
    final int? transactionChainId = unsignedTransaction.chainId;
    if (transactionChainId != null && transactionChainId != chain.chainId) {
      throw const DexException('HashKey withdrawal chain mismatch.');
    }

    final EthPrivateKey credentials = EthPrivateKey.fromHex(
      account.privateKeyHex,
    );
    final Uint8List signed = signTransactionRaw(
      unsignedTransaction.transaction,
      credentials,
      chainId: chain.chainId,
    );
    final Uint8List rawTransaction = unsignedTransaction.transaction.isEIP1559
        ? prependTransactionType(0x02, signed)
        : signed;
    return _encodeTransaction(rawTransaction, encoding: normalizedEncoding);
  }
}

/// Default decoder for encoded HashKey/EVM unsigned transactions.
final class DefaultEvmUnsignedTransactionDecoder
    implements EvmUnsignedTransactionDecoder {
  const DefaultEvmUnsignedTransactionDecoder();

  @override
  EvmUnsignedTransaction decodeSerializedTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required String serializedTransaction,
    required String encoding,
    Map<String, dynamic>? metadata,
  }) {
    final String normalizedEncoding = _normalizeEncoding(encoding);
    final Map<String, dynamic> transactionMetadata =
        metadata ?? const <String, dynamic>{};
    if (transactionMetadata.isNotEmpty) {
      _validateMetadataIntentPrefix(
        account: account,
        chain: chain,
        payload: _readPayload(transactionMetadata),
      );
    }

    final Uint8List? transactionBytes = _tryDecodeTransaction(
      serializedTransaction,
      encoding: normalizedEncoding,
    );
    if (transactionBytes != null) {
      return _buildTransactionFromBytes(
        account: account,
        chain: chain,
        transactionBytes: transactionBytes,
      );
    }
    if (transactionMetadata.isEmpty) {
      throw const DexException('Invalid unsigned transaction payload.');
    }

    return _buildTransactionFromMetadata(
      account: account,
      chain: chain,
      metadata: transactionMetadata,
    );
  }

  EvmUnsignedTransaction _buildTransactionFromMetadata({
    required EvmAccount account,
    required EvmChainConfig chain,
    required Map<String, dynamic> metadata,
  }) {
    final Map<String, dynamic> payload = _readPayload(metadata);
    _validateMetadataIntentPrefix(
      account: account,
      chain: chain,
      payload: payload,
    );
    final int? gasLimit = _parseNullableInt(
      _readAny(payload, 'gasLimit', 'gas_limit', 'gas'),
      fieldName: 'gasLimit',
    );
    final int? nonce = _parseNullableInt(
      _readAny(payload, 'nonce'),
      fieldName: 'nonce',
    );
    if (gasLimit == null || nonce == null) {
      throw const DexException(
        'HashKey withdrawal transaction gas and nonce are required.',
      );
    }

    final BigInt valueWei = _parseBigInt(
      _readAny(payload, 'value', 'valueWei', 'value_wei'),
      fieldName: 'value',
    );
    final BigInt? gasPriceWei = _parseNullableBigInt(
      _readAny(
        payload,
        'gasPriceWei',
        'gas_price_wei',
        'gasPrice',
        'gas_price',
      ),
    );
    final BigInt? maxFeePerGasWei = _parseNullableBigInt(
      _readAny(
        payload,
        'maxFeePerGasWei',
        'max_fee_per_gas_wei',
        'maxFeePerGas',
        'max_fee_per_gas',
      ),
    );
    final BigInt? maxPriorityFeePerGasWei = _parseNullableBigInt(
      _readAny(
        payload,
        'maxPriorityFeePerGasWei',
        'max_priority_fee_per_gas_wei',
        'maxPriorityFeePerGas',
        'max_priority_fee_per_gas',
      ),
    );
    final bool hasMaxFee = maxFeePerGasWei != null;
    final bool hasPriorityFee = maxPriorityFeePerGasWei != null;
    if (hasMaxFee != hasPriorityFee) {
      throw const DexException(
        'HashKey withdrawal EIP-1559 fees are incomplete.',
      );
    }
    if (gasPriceWei == null && maxFeePerGasWei == null) {
      throw const DexException(
        'HashKey withdrawal transaction gas price is required.',
      );
    }

    final Transaction transaction = Transaction(
      from: account.ethereumAddress,
      to: _parseAddress(
        _readAny(payload, 'to', 'recipient', 'toAddress', 'to_address'),
      ),
      value: EtherAmount.inWei(valueWei),
      data: _parseHexBytes(_readAny(payload, 'data', 'input')),
      nonce: nonce,
      maxGas: gasLimit,
      gasPrice: maxFeePerGasWei == null && maxPriorityFeePerGasWei == null
          ? _toNullableWei(gasPriceWei)
          : null,
      maxFeePerGas: _toNullableWei(maxFeePerGasWei),
      maxPriorityFeePerGas: _toNullableWei(maxPriorityFeePerGasWei),
    );
    return _unsignedFromTransaction(
      account: account,
      transaction: transaction,
      chainId: _parseNullableChainId(payload),
    );
  }

  EvmUnsignedTransaction _buildTransactionFromBytes({
    required EvmAccount account,
    required EvmChainConfig chain,
    required Uint8List transactionBytes,
  }) {
    if (transactionBytes.isEmpty) {
      throw const DexException('Unsigned transaction payload is empty.');
    }
    if (transactionBytes.first == 0x02) {
      return _buildEip1559Transaction(
        account: account,
        chain: chain,
        payload: transactionBytes.sublist(1),
      );
    }
    return _buildLegacyTransaction(
      account: account,
      chain: chain,
      payload: transactionBytes,
    );
  }

  EvmUnsignedTransaction _buildLegacyTransaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required Uint8List payload,
  }) {
    final _RlpItem item = _RlpDecoder(payload).decode();
    final List<_RlpItem> fields = _asRlpList(item, 'legacy transaction');
    if (fields.length != 6 && fields.length != 9) {
      throw const DexException('Unsupported legacy EVM transaction payload.');
    }
    if (fields.length == 9) {
      final BigInt chainId = _asRlpBigInt(fields[6], 'chainId');
      final BigInt r = _asRlpBigInt(fields[7], 'r');
      final BigInt s = _asRlpBigInt(fields[8], 's');
      if (chainId != BigInt.from(chain.chainId) ||
          r != BigInt.zero ||
          s != BigInt.zero) {
        throw const DexException('Invalid unsigned EVM transaction payload.');
      }
    }

    final Transaction transaction = Transaction(
      from: account.ethereumAddress,
      nonce: _asRlpInt(fields[0], 'nonce'),
      gasPrice: EtherAmount.inWei(_asRlpBigInt(fields[1], 'gasPrice')),
      maxGas: _asRlpInt(fields[2], 'gasLimit'),
      to: _asRlpAddress(fields[3]),
      value: EtherAmount.inWei(_asRlpBigInt(fields[4], 'value')),
      data: _asRlpBytes(fields[5], 'data'),
    );
    return _unsignedFromTransaction(
      account: account,
      transaction: transaction,
      chainId: fields.length == 9
          ? _asRlpBigInt(fields[6], 'chainId').toInt()
          : null,
    );
  }

  EvmUnsignedTransaction _buildEip1559Transaction({
    required EvmAccount account,
    required EvmChainConfig chain,
    required Uint8List payload,
  }) {
    final _RlpItem item = _RlpDecoder(payload).decode();
    final List<_RlpItem> fields = _asRlpList(item, 'EIP-1559 transaction');
    if (fields.length != 9) {
      throw const DexException('Unsupported EIP-1559 transaction payload.');
    }

    final BigInt chainId = _asRlpBigInt(fields[0], 'chainId');
    if (chainId != BigInt.from(chain.chainId)) {
      throw const DexException('HashKey withdrawal chain mismatch.');
    }
    if (_asRlpList(fields[8], 'accessList').isNotEmpty) {
      throw const DexException(
        'EVM withdrawal access lists are not supported.',
      );
    }

    final Transaction transaction = Transaction(
      from: account.ethereumAddress,
      nonce: _asRlpInt(fields[1], 'nonce'),
      maxPriorityFeePerGas: EtherAmount.inWei(
        _asRlpBigInt(fields[2], 'maxPriorityFeePerGas'),
      ),
      maxFeePerGas: EtherAmount.inWei(_asRlpBigInt(fields[3], 'maxFeePerGas')),
      maxGas: _asRlpInt(fields[4], 'gasLimit'),
      to: _asRlpAddress(fields[5]),
      value: EtherAmount.inWei(_asRlpBigInt(fields[6], 'value')),
      data: _asRlpBytes(fields[7], 'data'),
    );
    return _unsignedFromTransaction(
      account: account,
      transaction: transaction,
      chainId: chainId.toInt(),
    );
  }

  EvmUnsignedTransaction _unsignedFromTransaction({
    required EvmAccount account,
    required Transaction transaction,
    required int? chainId,
  }) {
    return EvmUnsignedTransaction(
      transaction: transaction,
      from: transaction.from ?? account.ethereumAddress,
      to: transaction.to,
      valueWei: transaction.value?.getInWei ?? BigInt.zero,
      data: transaction.data ?? Uint8List(0),
      chainId: chainId,
    );
  }

  void _validateMetadataIntentPrefix({
    required EvmAccount account,
    required EvmChainConfig chain,
    required Map<String, dynamic> payload,
  }) {
    final String requestedFrom = _readNullableString(
      _readAny(payload, 'from', 'fromAddress', 'from_address'),
    );
    if (requestedFrom.isNotEmpty &&
        requestedFrom.toLowerCase() != account.address.toLowerCase()) {
      throw const DexException(
        'Current wallet does not match selected account.',
      );
    }

    final int? chainId = _parseNullableChainId(payload);
    if (chainId != null && chainId != chain.chainId) {
      throw const DexException('HashKey withdrawal chain mismatch.');
    }
  }

  int? _parseNullableChainId(Map<String, dynamic> payload) {
    final BigInt? parsed = _parseNullableBigInt(
      _readAny(payload, 'chainId', 'chain_id'),
    );
    if (parsed == null) {
      return null;
    }
    if (parsed < BigInt.zero || parsed > BigInt.from(0x7fffffff)) {
      throw const DexException('Withdrawal transaction chainId is too large.');
    }
    return parsed.toInt();
  }

  Map<String, dynamic> _readPayload(Map<String, dynamic> metadata) {
    final Object? evmPayload = _readAny(
      metadata,
      'evmPayload',
      'evm_payload',
      'transaction',
      'tx',
    );
    if (evmPayload is Map<String, dynamic>) {
      return evmPayload;
    }
    if (evmPayload is Map<Object?, Object?>) {
      return evmPayload.map(
        (Object? key, Object? value) => MapEntry('$key', value),
      );
    }
    return metadata;
  }

  Object? _readAny(
    Map<String, dynamic> payload,
    String key, [
    String? alt1,
    String? alt2,
    String? alt3,
    String? alt4,
    String? alt5,
  ]) {
    for (final String? candidate in <String?>[
      key,
      alt1,
      alt2,
      alt3,
      alt4,
      alt5,
    ]) {
      if (candidate != null && payload.containsKey(candidate)) {
        return payload[candidate];
      }
    }
    return null;
  }

  EthereumAddress _parseAddress(Object? value) {
    final String address = _readNullableString(value);
    if (!EvmAccount.isValidAddress(address)) {
      throw const DexException('Invalid withdrawal transaction recipient.');
    }
    return EthereumAddress.fromHex(address);
  }

  Uint8List _parseHexBytes(Object? value) {
    final String normalized = _readNullableString(value);
    if (normalized.isEmpty) {
      return Uint8List(0);
    }
    try {
      return hexToBytes(normalized);
    } catch (_) {
      throw const DexException('Invalid withdrawal transaction data.');
    }
  }

  EtherAmount? _toNullableWei(BigInt? value) {
    if (value == null) {
      return null;
    }
    return EtherAmount.inWei(value);
  }

  BigInt _parseBigInt(Object? value, {required String fieldName}) {
    final BigInt? parsed = _parseNullableBigInt(value);
    if (parsed == null) {
      throw DexException('Invalid withdrawal transaction $fieldName.');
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
      throw DexException('Withdrawal transaction $fieldName is too large.');
    }
    return parsed.toInt();
  }

  String _readNullableString(Object? value) {
    if (value == null) {
      return '';
    }
    if (value is String) {
      return value.trim();
    }
    return '$value'.trim();
  }

  Uint8List? _tryDecodeTransaction(
    String serializedTransaction, {
    required String encoding,
  }) {
    final String payload = serializedTransaction.trim();
    if (payload.isEmpty) {
      return null;
    }
    try {
      return switch (encoding) {
        'base64' => Uint8List.fromList(base64Decode(payload)),
        _ => hexToBytes(payload),
      };
    } catch (_) {
      return null;
    }
  }

  List<_RlpItem> _asRlpList(_RlpItem item, String fieldName) {
    if (item is _RlpList) {
      return item.items;
    }
    throw DexException('Invalid $fieldName RLP list.');
  }

  Uint8List _asRlpBytes(_RlpItem item, String fieldName) {
    if (item is _RlpBytes) {
      return item.bytes;
    }
    throw DexException('Invalid $fieldName RLP bytes.');
  }

  BigInt _asRlpBigInt(_RlpItem item, String fieldName) {
    final Uint8List bytes = _asRlpBytes(item, fieldName);
    if (bytes.isEmpty) {
      return BigInt.zero;
    }
    return bytesToUnsignedInt(bytes);
  }

  int _asRlpInt(_RlpItem item, String fieldName) {
    final BigInt value = _asRlpBigInt(item, fieldName);
    if (value < BigInt.zero || value > BigInt.from(0x7fffffff)) {
      throw DexException('Withdrawal transaction $fieldName is too large.');
    }
    return value.toInt();
  }

  EthereumAddress? _asRlpAddress(_RlpItem item) {
    final Uint8List bytes = _asRlpBytes(item, 'address');
    if (bytes.isEmpty) {
      return null;
    }
    if (bytes.length != 20) {
      throw const DexException('Invalid withdrawal transaction recipient.');
    }
    return EthereumAddress.fromHex(
      bytesToHex(bytes, include0x: true, padToEvenLength: true),
    );
  }
}

sealed class _RlpItem {
  const _RlpItem();
}

final class _RlpBytes extends _RlpItem {
  const _RlpBytes(this.bytes);

  final Uint8List bytes;
}

final class _RlpList extends _RlpItem {
  const _RlpList(this.items);

  final List<_RlpItem> items;
}

final class _RlpDecoder {
  const _RlpDecoder(this._data);

  final Uint8List _data;

  _RlpItem decode() {
    final (_RlpItem item, int offset) = _decodeAt(0);
    if (offset != _data.length) {
      throw const DexException('Invalid unsigned transaction RLP payload.');
    }
    return item;
  }

  (_RlpItem, int) _decodeAt(int offset) {
    if (offset >= _data.length) {
      throw const DexException('Invalid unsigned transaction RLP payload.');
    }

    final int prefix = _data[offset];
    if (prefix <= 0x7f) {
      return (_RlpBytes(Uint8List.fromList(<int>[prefix])), offset + 1);
    }
    if (prefix <= 0xb7) {
      final int length = prefix - 0x80;
      final int start = offset + 1;
      final int end = start + length;
      return (_RlpBytes(_slice(start, end)), end);
    }
    if (prefix <= 0xbf) {
      final int lengthOfLength = prefix - 0xb7;
      final int lengthStart = offset + 1;
      final int lengthEnd = lengthStart + lengthOfLength;
      final int length = _readLength(lengthStart, lengthEnd);
      final int start = lengthEnd;
      final int end = start + length;
      return (_RlpBytes(_slice(start, end)), end);
    }
    if (prefix <= 0xf7) {
      final int length = prefix - 0xc0;
      final int start = offset + 1;
      return (_decodeList(start, start + length), start + length);
    }

    final int lengthOfLength = prefix - 0xf7;
    final int lengthStart = offset + 1;
    final int lengthEnd = lengthStart + lengthOfLength;
    final int length = _readLength(lengthStart, lengthEnd);
    final int start = lengthEnd;
    return (_decodeList(start, start + length), start + length);
  }

  _RlpList _decodeList(int start, int end) {
    _checkRange(start, end);
    int offset = start;
    final List<_RlpItem> items = <_RlpItem>[];
    while (offset < end) {
      final (_RlpItem item, int nextOffset) = _decodeAt(offset);
      if (nextOffset > end) {
        throw const DexException('Invalid unsigned transaction RLP list.');
      }
      items.add(item);
      offset = nextOffset;
    }
    if (offset != end) {
      throw const DexException('Invalid unsigned transaction RLP list.');
    }
    return _RlpList(items);
  }

  int _readLength(int start, int end) {
    final Uint8List bytes = _slice(start, end);
    if (bytes.isEmpty) {
      throw const DexException('Invalid unsigned transaction RLP length.');
    }
    final BigInt value = bytesToUnsignedInt(bytes);
    if (value > BigInt.from(0x7fffffff)) {
      throw const DexException('Unsigned transaction RLP item is too large.');
    }
    return value.toInt();
  }

  Uint8List _slice(int start, int end) {
    _checkRange(start, end);
    return Uint8List.fromList(_data.sublist(start, end));
  }

  void _checkRange(int start, int end) {
    if (start < 0 || end < start || end > _data.length) {
      throw const DexException('Invalid unsigned transaction RLP payload.');
    }
  }
}
