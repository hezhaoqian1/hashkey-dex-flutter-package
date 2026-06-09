// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evm_swap_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvmSwapUserContextDto _$EvmSwapUserContextDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapUserContextDto(wallet: json['wallet'] as String);

Map<String, dynamic> _$EvmSwapUserContextDtoToJson(
  _EvmSwapUserContextDto instance,
) => <String, dynamic>{'wallet': instance.wallet};

_EvmSwapQuotePayloadDto _$EvmSwapQuotePayloadDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapQuotePayloadDto(
  inputMint: json['inputMint'] as String,
  outputMint: json['outputMint'] as String,
  amount: json['amount'] as String,
  slippageBps: (json['slippageBps'] as num).toInt(),
  onlyDirectRoutes: json['onlyDirectRoutes'] as bool,
);

Map<String, dynamic> _$EvmSwapQuotePayloadDtoToJson(
  _EvmSwapQuotePayloadDto instance,
) => <String, dynamic>{
  'inputMint': instance.inputMint,
  'outputMint': instance.outputMint,
  'amount': instance.amount,
  'slippageBps': instance.slippageBps,
  'onlyDirectRoutes': instance.onlyDirectRoutes,
};

_EvmSwapQuoteRequestDto _$EvmSwapQuoteRequestDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapQuoteRequestDto(
  aggregator: json['aggregator'] as String,
  chainId: json['chainId'] as String,
  userContext: EvmSwapUserContextDto.fromJson(
    json['userContext'] as Map<String, dynamic>,
  ),
  quoteRequest: EvmSwapQuotePayloadDto.fromJson(
    json['quoteRequest'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$EvmSwapQuoteRequestDtoToJson(
  _EvmSwapQuoteRequestDto instance,
) => <String, dynamic>{
  'aggregator': instance.aggregator,
  'chainId': instance.chainId,
  'userContext': instance.userContext.toJson(),
  'quoteRequest': instance.quoteRequest.toJson(),
};

_EvmSwapBuildRequestDto _$EvmSwapBuildRequestDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapBuildRequestDto(
  aggregator: json['aggregator'] as String,
  chainId: json['chainId'] as String,
  aggregatorPayload: json['aggregatorPayload'] as Map<String, dynamic>,
  userPublicKey: json['userPublicKey'] as String,
  chainSpecific: json['chainSpecific'] as Map<String, dynamic>,
  sourceAddress: json['source_address'] as String,
);

Map<String, dynamic> _$EvmSwapBuildRequestDtoToJson(
  _EvmSwapBuildRequestDto instance,
) => <String, dynamic>{
  'aggregator': instance.aggregator,
  'chainId': instance.chainId,
  'aggregatorPayload': instance.aggregatorPayload,
  'userPublicKey': instance.userPublicKey,
  'chainSpecific': instance.chainSpecific,
  'source_address': instance.sourceAddress,
};

_EvmSwapSubmitRequestDto _$EvmSwapSubmitRequestDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapSubmitRequestDto(
  chainId: json['chainId'] as String,
  signedTransaction: json['signedTransaction'] as String,
  txHash: json['txHash'] as String?,
  chainSpecific: json['chainSpecific'] as Map<String, dynamic>,
);

Map<String, dynamic> _$EvmSwapSubmitRequestDtoToJson(
  _EvmSwapSubmitRequestDto instance,
) => <String, dynamic>{
  'chainId': instance.chainId,
  'signedTransaction': instance.signedTransaction,
  'txHash': ?instance.txHash,
  'chainSpecific': instance.chainSpecific,
};

_EvmSwapQuoteSummaryDto _$EvmSwapQuoteSummaryDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapQuoteSummaryDto(
  inAmount: _readNullableString(_readSnakeOrCamel(json, 'in_amount')),
  outAmount: _readNullableString(_readSnakeOrCamel(json, 'out_amount')),
  priceImpactPct: _readNullableString(
    _readSnakeOrCamel(json, 'price_impact_pct'),
  ),
  slippageBps: _readSnakeOrCamel(json, 'slippage_bps') == null
      ? 0
      : _readInt(_readSnakeOrCamel(json, 'slippage_bps')),
  expiresAt: _readTimestamp(_readSnakeOrCamel(json, 'expires_at')),
  platformFeeBps: _readNullableString(
    _readSnakeOrCamel(json, 'platform_fee_bps'),
  ),
  priorityFeeLamports: _readNullableString(
    _readSnakeOrCamel(json, 'priority_fee_lamports'),
  ),
);

Map<String, dynamic> _$EvmSwapQuoteSummaryDtoToJson(
  _EvmSwapQuoteSummaryDto instance,
) => <String, dynamic>{
  'in_amount': instance.inAmount,
  'out_amount': instance.outAmount,
  'price_impact_pct': instance.priceImpactPct,
  'slippage_bps': instance.slippageBps,
  'expires_at': _writeTimestamp(instance.expiresAt),
  'platform_fee_bps': instance.platformFeeBps,
  'priority_fee_lamports': instance.priorityFeeLamports,
};

_EvmSwapSubmitResponseDto _$EvmSwapSubmitResponseDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapSubmitResponseDto(
  txHash: _readNullableString(_readSnakeOrCamel(json, 'tx_hash')),
  chainId: _readNullableString(_readSnakeOrCamel(json, 'chain_id')),
  status: json['status'] == null
      ? EvmSwapTransactionStatus.unspecified
      : _readTransactionStatus(json['status']),
  submittedAt: _readTimestamp(_readSnakeOrCamel(json, 'submitted_at')),
  chainSpecific: _readSnakeOrCamel(json, 'chain_specific') == null
      ? const <String, dynamic>{}
      : _readJsonMap(_readSnakeOrCamel(json, 'chain_specific')),
);

Map<String, dynamic> _$EvmSwapSubmitResponseDtoToJson(
  _EvmSwapSubmitResponseDto instance,
) => <String, dynamic>{
  'tx_hash': instance.txHash,
  'chain_id': instance.chainId,
  'status': _$EvmSwapTransactionStatusEnumMap[instance.status]!,
  'submitted_at': _writeTimestamp(instance.submittedAt),
  'chain_specific': instance.chainSpecific,
};

const _$EvmSwapTransactionStatusEnumMap = {
  EvmSwapTransactionStatus.unspecified: 'unspecified',
  EvmSwapTransactionStatus.pending: 'pending',
  EvmSwapTransactionStatus.broadcasted: 'broadcasted',
  EvmSwapTransactionStatus.success: 'success',
  EvmSwapTransactionStatus.failed: 'failed',
  EvmSwapTransactionStatus.timeout: 'timeout',
};

_EvmSwapQuoteResponseDto _$EvmSwapQuoteResponseDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapQuoteResponseDto(
  chainId: _readNullableString(_readSnakeOrCamel(json, 'chain_id')),
  aggregator: json['aggregator'] == null
      ? ''
      : _readAggregatorName(json['aggregator']),
  quote: json['quote'] == null
      ? null
      : EvmSwapQuoteSummaryDto.fromJson(json['quote'] as Map<String, dynamic>),
  aggregatorPayload: _readSnakeOrCamel(json, 'aggregator_payload') == null
      ? const <String, dynamic>{}
      : _readJsonMap(_readSnakeOrCamel(json, 'aggregator_payload')),
  chainSpecific: _readSnakeOrCamel(json, 'chain_specific') == null
      ? const <String, dynamic>{}
      : _readJsonMap(_readSnakeOrCamel(json, 'chain_specific')),
);

Map<String, dynamic> _$EvmSwapQuoteResponseDtoToJson(
  _EvmSwapQuoteResponseDto instance,
) => <String, dynamic>{
  'chain_id': instance.chainId,
  'aggregator': instance.aggregator,
  'quote': instance.quote,
  'aggregator_payload': instance.aggregatorPayload,
  'chain_specific': instance.chainSpecific,
};

_EvmSwapPayloadDto _$EvmSwapPayloadDtoFromJson(Map<String, dynamic> json) =>
    _EvmSwapPayloadDto(
      to: _readNullableString(json['to']),
      data: _readNullableString(json['data']),
      value: _readNullableString(json['value']),
      fromAddress: _readNullableString(json['from']),
      spender: _readNullableString(json['spender']),
      gasLimit: _readNullableString(json['gasLimit']),
      gasPriceWei: _readNullableString(json['gasPriceWei']),
      unsignedTx: _readNullableString(json['unsignedTx']),
      unsignedTxEncoding: _readNullableString(json['unsignedTxEncoding']),
      nonce: _readNullableString(json['nonce']),
      txType: _readNullableString(json['txType']),
      chainId: _readNullableString(json['chainId']),
    );

Map<String, dynamic> _$EvmSwapPayloadDtoToJson(_EvmSwapPayloadDto instance) =>
    <String, dynamic>{
      'to': instance.to,
      'data': instance.data,
      'value': instance.value,
      'from': instance.fromAddress,
      'spender': instance.spender,
      'gasLimit': instance.gasLimit,
      'gasPriceWei': instance.gasPriceWei,
      'unsignedTx': instance.unsignedTx,
      'unsignedTxEncoding': instance.unsignedTxEncoding,
      'nonce': instance.nonce,
      'txType': instance.txType,
      'chainId': instance.chainId,
    };

_EvmSwapBuildResponseDto _$EvmSwapBuildResponseDtoFromJson(
  Map<String, dynamic> json,
) => _EvmSwapBuildResponseDto(
  chainId: _readNullableString(_readSnakeOrCamel(json, 'chain_id')),
  aggregator: json['aggregator'] == null
      ? ''
      : _readAggregatorName(json['aggregator']),
  evmPayload: _readSnakeOrCamel(json, 'evm_payload') == null
      ? const <String, dynamic>{}
      : _readJsonMap(_readSnakeOrCamel(json, 'evm_payload')),
  aggregatorPayload: _readSnakeOrCamel(json, 'aggregator_payload') == null
      ? const <String, dynamic>{}
      : _readJsonMap(_readSnakeOrCamel(json, 'aggregator_payload')),
  chainSpecific: _readSnakeOrCamel(json, 'chain_specific') == null
      ? const <String, dynamic>{}
      : _readJsonMap(_readSnakeOrCamel(json, 'chain_specific')),
);

Map<String, dynamic> _$EvmSwapBuildResponseDtoToJson(
  _EvmSwapBuildResponseDto instance,
) => <String, dynamic>{
  'chain_id': instance.chainId,
  'aggregator': instance.aggregator,
  'evm_payload': instance.evmPayload,
  'aggregator_payload': instance.aggregatorPayload,
  'chain_specific': instance.chainSpecific,
};
