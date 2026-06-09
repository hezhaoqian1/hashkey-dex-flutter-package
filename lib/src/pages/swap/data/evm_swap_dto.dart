import 'package:freezed_annotation/freezed_annotation.dart';

import 'evm_swap_api.dart';

part 'evm_swap_dto.freezed.dart';
part 'evm_swap_dto.g.dart';

Object? _readSnakeOrCamel(Map json, String key) {
  return json[key] ?? json[_snakeToLowerCamel(key)];
}

String _snakeToLowerCamel(String value) {
  final List<String> parts = value.split('_');
  if (parts.length <= 1) {
    return value;
  }
  final Iterable<String> tail = parts.skip(1).map((String part) {
    if (part.isEmpty) {
      return part;
    }
    return part[0].toUpperCase() + part.substring(1);
  });
  return parts.first + tail.join();
}

String _readAggregatorName(Object? value) {
  if (value is String) {
    final String trimmed = value.trim();
    return switch (trimmed) {
      '1' => 'AGGREGATOR_JUPITER',
      '2' => 'AGGREGATOR_OKX',
      '3' => 'AGGREGATOR_MANUAL',
      '4' => 'AGGREGATOR_AUTO',
      '5' => 'AGGREGATOR_HASHKEY',
      _ => trimmed,
    };
  }
  if (value is num) {
    return switch (value.toInt()) {
      1 => 'AGGREGATOR_JUPITER',
      2 => 'AGGREGATOR_OKX',
      3 => 'AGGREGATOR_MANUAL',
      4 => 'AGGREGATOR_AUTO',
      5 => 'AGGREGATOR_HASHKEY',
      _ => '',
    };
  }
  return '';
}

EvmSwapTransactionStatus _readTransactionStatus(Object? value) {
  if (value is String) {
    final String normalized = value.trim().toLowerCase();
    return switch (normalized) {
      '1' ||
      'pending' ||
      'tx_status_pending' => EvmSwapTransactionStatus.pending,
      '2' ||
      'broadcasted' ||
      'tx_status_broadcasted' => EvmSwapTransactionStatus.broadcasted,
      '3' ||
      'success' ||
      'tx_status_success' => EvmSwapTransactionStatus.success,
      '4' || 'failed' || 'tx_status_failed' => EvmSwapTransactionStatus.failed,
      '5' ||
      'timeout' ||
      'tx_status_timeout' => EvmSwapTransactionStatus.timeout,
      _ => EvmSwapTransactionStatus.unspecified,
    };
  }
  if (value is num) {
    return switch (value.toInt()) {
      1 => EvmSwapTransactionStatus.pending,
      2 => EvmSwapTransactionStatus.broadcasted,
      3 => EvmSwapTransactionStatus.success,
      4 => EvmSwapTransactionStatus.failed,
      5 => EvmSwapTransactionStatus.timeout,
      _ => EvmSwapTransactionStatus.unspecified,
    };
  }
  return EvmSwapTransactionStatus.unspecified;
}

String? _readNullableString(Object? value) {
  if (value is String) {
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  if (value is num) {
    if (value.isFinite && value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }
  if (value is bool) {
    return value.toString();
  }
  return null;
}

int _readInt(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value is String) {
    return int.tryParse(value.trim()) ?? 0;
  }
  return 0;
}

DateTime? _readTimestamp(Object? value) {
  if (value is String) {
    return DateTime.tryParse(value);
  }

  final Map<String, dynamic> payload = _asMap(value);
  final int? seconds = _readNullableInt(
    payload['seconds'] ?? payload['secondsValue'],
  );
  if (seconds == null) {
    return null;
  }
  final int nanos = _readNullableInt(payload['nanos']) ?? 0;
  final int milliseconds = (nanos / Duration.microsecondsPerSecond).floor();
  return DateTime.fromMillisecondsSinceEpoch(
    (seconds * Duration.millisecondsPerSecond) + milliseconds,
    isUtc: true,
  );
}

String? _writeTimestamp(DateTime? value) {
  return value?.toUtc().toIso8601String();
}

Map<String, dynamic> _readJsonMap(Object? value) {
  final Object? normalized = _readStructValue(value);
  return Map<String, dynamic>.unmodifiable(_asMap(normalized));
}

Object? _readStructValue(Object? value) {
  if (value is List<Object?>) {
    return value.map(_readStructValue).toList(growable: false);
  }

  final Map<String, dynamic>? payload = _asNullableMap(value);
  if (payload == null) {
    return value;
  }

  if (payload.containsKey('fields')) {
    return _readStructFields(payload['fields']);
  }
  if (payload.containsKey('string_value') ||
      payload.containsKey('stringValue')) {
    return payload['string_value'] ?? payload['stringValue'];
  }
  if (payload.containsKey('number_value') ||
      payload.containsKey('numberValue')) {
    return payload['number_value'] ?? payload['numberValue'];
  }
  if (payload.containsKey('bool_value') || payload.containsKey('boolValue')) {
    return payload['bool_value'] ?? payload['boolValue'];
  }
  if (payload.containsKey('null_value') || payload.containsKey('nullValue')) {
    return null;
  }
  if (payload.containsKey('struct_value') ||
      payload.containsKey('structValue')) {
    return _readStructValue(payload['struct_value'] ?? payload['structValue']);
  }
  if (payload.containsKey('list_value') || payload.containsKey('listValue')) {
    final Map<String, dynamic> listValue = _asMap(
      payload['list_value'] ?? payload['listValue'],
    );
    final Object? values = listValue['values'];
    if (values is List<Object?>) {
      return values.map(_readStructValue).toList(growable: false);
    }
    return <Object?>[];
  }

  return payload.map(
    (String key, dynamic item) =>
        MapEntry<String, dynamic>(key, _readStructValue(item)),
  );
}

Map<String, dynamic> _readStructFields(Object? value) {
  return _asMap(value).map(
    (String key, dynamic item) =>
        MapEntry<String, dynamic>(key, _readStructValue(item)),
  );
}

Map<String, dynamic> _asMap(Object? value) {
  return _asNullableMap(value) ?? <String, dynamic>{};
}

Map<String, dynamic>? _asNullableMap(Object? value) {
  if (value is Map<String, dynamic>) {
    return value;
  }
  if (value is Map<Object?, Object?>) {
    return value.map((Object? key, Object? item) => MapEntry('$key', item));
  }
  return null;
}

int? _readNullableInt(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value is String) {
    return int.tryParse(value.trim());
  }
  return null;
}

@freezed
abstract class EvmSwapUserContextDto with _$EvmSwapUserContextDto {
  const factory EvmSwapUserContextDto({required String wallet}) =
      _EvmSwapUserContextDto;

  factory EvmSwapUserContextDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapUserContextDtoFromJson(json);
}

@freezed
abstract class EvmSwapQuotePayloadDto with _$EvmSwapQuotePayloadDto {
  const factory EvmSwapQuotePayloadDto({
    required String inputMint,
    required String outputMint,
    required String amount,
    required int slippageBps,
    required bool onlyDirectRoutes,
  }) = _EvmSwapQuotePayloadDto;

  factory EvmSwapQuotePayloadDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapQuotePayloadDtoFromJson(json);
}

@freezed
abstract class EvmSwapQuoteRequestDto with _$EvmSwapQuoteRequestDto {
  @JsonSerializable(explicitToJson: true)
  const factory EvmSwapQuoteRequestDto({
    required String aggregator,
    @JsonKey(name: 'chainId') required String chainId,
    required EvmSwapUserContextDto userContext,
    required EvmSwapQuotePayloadDto quoteRequest,
  }) = _EvmSwapQuoteRequestDto;

  factory EvmSwapQuoteRequestDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapQuoteRequestDtoFromJson(json);
}

@freezed
abstract class EvmSwapBuildRequestDto with _$EvmSwapBuildRequestDto {
  const factory EvmSwapBuildRequestDto({
    required String aggregator,
    @JsonKey(name: 'chainId') required String chainId,
    @JsonKey(name: 'aggregatorPayload')
    required Map<String, dynamic> aggregatorPayload,
    @JsonKey(name: 'userPublicKey') required String userPublicKey,
    @JsonKey(name: 'chainSpecific') required Map<String, dynamic> chainSpecific,
    @JsonKey(name: 'source_address') required String sourceAddress,
  }) = _EvmSwapBuildRequestDto;

  factory EvmSwapBuildRequestDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapBuildRequestDtoFromJson(json);
}

@freezed
abstract class EvmSwapSubmitRequestDto with _$EvmSwapSubmitRequestDto {
  const factory EvmSwapSubmitRequestDto({
    @JsonKey(name: 'chainId') required String chainId,
    @JsonKey(name: 'signedTransaction') required String signedTransaction,
    @JsonKey(name: 'txHash', includeIfNull: false) String? txHash,
    @JsonKey(name: 'chainSpecific') required Map<String, dynamic> chainSpecific,
  }) = _EvmSwapSubmitRequestDto;

  factory EvmSwapSubmitRequestDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapSubmitRequestDtoFromJson(json);
}

@freezed
abstract class EvmSwapQuoteSummaryDto with _$EvmSwapQuoteSummaryDto {
  const factory EvmSwapQuoteSummaryDto({
    @JsonKey(
      name: 'in_amount',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? inAmount,
    @JsonKey(
      name: 'out_amount',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? outAmount,
    @JsonKey(
      name: 'price_impact_pct',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? priceImpactPct,
    @JsonKey(
      name: 'slippage_bps',
      readValue: _readSnakeOrCamel,
      fromJson: _readInt,
    )
    @Default(0)
    int slippageBps,
    @JsonKey(
      name: 'expires_at',
      readValue: _readSnakeOrCamel,
      fromJson: _readTimestamp,
      toJson: _writeTimestamp,
    )
    DateTime? expiresAt,
    @JsonKey(
      name: 'platform_fee_bps',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? platformFeeBps,
    @JsonKey(
      name: 'priority_fee_lamports',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? priorityFeeLamports,
  }) = _EvmSwapQuoteSummaryDto;

  factory EvmSwapQuoteSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapQuoteSummaryDtoFromJson(json);

  const EvmSwapQuoteSummaryDto._();

  EvmSwapQuoteSummary? toModel() {
    final String? resolvedInAmount = inAmount;
    final String? resolvedOutAmount = outAmount;
    if (resolvedInAmount == null || resolvedOutAmount == null) {
      return null;
    }
    return EvmSwapQuoteSummary(
      inAmount: resolvedInAmount,
      outAmount: resolvedOutAmount,
      slippageBps: slippageBps < 0 ? 0 : slippageBps,
      priceImpactPct: priceImpactPct,
      platformFeeBps: platformFeeBps,
      priorityFeeLamports: priorityFeeLamports,
      expiresAt: expiresAt,
    );
  }
}

@freezed
abstract class EvmSwapSubmitResponseDto with _$EvmSwapSubmitResponseDto {
  const factory EvmSwapSubmitResponseDto({
    @JsonKey(
      name: 'tx_hash',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? txHash,
    @JsonKey(
      name: 'chain_id',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? chainId,
    @JsonKey(fromJson: _readTransactionStatus)
    @Default(EvmSwapTransactionStatus.unspecified)
    EvmSwapTransactionStatus status,
    @JsonKey(
      name: 'submitted_at',
      readValue: _readSnakeOrCamel,
      fromJson: _readTimestamp,
      toJson: _writeTimestamp,
    )
    DateTime? submittedAt,
    @JsonKey(
      name: 'chain_specific',
      readValue: _readSnakeOrCamel,
      fromJson: _readJsonMap,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> chainSpecific,
  }) = _EvmSwapSubmitResponseDto;

  factory EvmSwapSubmitResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapSubmitResponseDtoFromJson(json);

  const EvmSwapSubmitResponseDto._();

  EvmSwapSubmitResult? toModel() {
    final String? resolvedTxHash = txHash;
    final String? resolvedChainId = chainId;
    if (resolvedTxHash == null || resolvedChainId == null) {
      return null;
    }
    return EvmSwapSubmitResult(
      txHash: resolvedTxHash,
      chainId: resolvedChainId,
      status: status,
      submittedAt: submittedAt,
      chainSpecific: chainSpecific,
    );
  }
}

@freezed
abstract class EvmSwapQuoteResponseDto with _$EvmSwapQuoteResponseDto {
  const factory EvmSwapQuoteResponseDto({
    @JsonKey(
      name: 'chain_id',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? chainId,
    @JsonKey(fromJson: _readAggregatorName) @Default('') String aggregator,
    EvmSwapQuoteSummaryDto? quote,
    @JsonKey(
      name: 'aggregator_payload',
      readValue: _readSnakeOrCamel,
      fromJson: _readJsonMap,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> aggregatorPayload,
    @JsonKey(
      name: 'chain_specific',
      readValue: _readSnakeOrCamel,
      fromJson: _readJsonMap,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> chainSpecific,
  }) = _EvmSwapQuoteResponseDto;

  factory EvmSwapQuoteResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapQuoteResponseDtoFromJson(json);

  const EvmSwapQuoteResponseDto._();

  EvmSwapQuote? toModel() {
    final String? resolvedChainId = chainId;
    final EvmSwapQuoteSummary? resolvedQuote = quote?.toModel();
    if (resolvedChainId == null ||
        aggregator.isEmpty ||
        resolvedQuote == null ||
        aggregatorPayload.isEmpty ||
        chainSpecific.isEmpty) {
      return null;
    }
    return EvmSwapQuote(
      chainId: resolvedChainId,
      aggregator: aggregator,
      quote: resolvedQuote,
      aggregatorPayload: aggregatorPayload,
      chainSpecific: chainSpecific,
    );
  }
}

@freezed
abstract class EvmSwapPayloadDto with _$EvmSwapPayloadDto {
  const factory EvmSwapPayloadDto({
    @JsonKey(fromJson: _readNullableString) String? to,
    @JsonKey(fromJson: _readNullableString) String? data,
    @JsonKey(fromJson: _readNullableString) String? value,
    @JsonKey(name: 'from', fromJson: _readNullableString) String? fromAddress,
    @JsonKey(fromJson: _readNullableString) String? spender,
    @JsonKey(fromJson: _readNullableString) String? gasLimit,
    @JsonKey(fromJson: _readNullableString) String? gasPriceWei,
    @JsonKey(fromJson: _readNullableString) String? unsignedTx,
    @JsonKey(fromJson: _readNullableString) String? unsignedTxEncoding,
    @JsonKey(fromJson: _readNullableString) String? nonce,
    @JsonKey(fromJson: _readNullableString) String? txType,
    @JsonKey(fromJson: _readNullableString) String? chainId,
  }) = _EvmSwapPayloadDto;

  factory EvmSwapPayloadDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapPayloadDtoFromJson(json);

  const EvmSwapPayloadDto._();

  EvmSwapPayload? toModel({required Map<String, dynamic> rawPayload}) {
    final String? resolvedTo = to;
    final String? resolvedData = data;
    if (resolvedTo == null || resolvedData == null) {
      return null;
    }
    return EvmSwapPayload(
      to: resolvedTo,
      data: resolvedData,
      value: value ?? '0',
      fromAddress: fromAddress,
      spender: spender,
      gasLimit: gasLimit,
      gasPriceWei: gasPriceWei,
      unsignedTx: unsignedTx,
      unsignedTxEncoding: unsignedTxEncoding,
      nonce: nonce,
      txType: txType,
      chainId: chainId,
      rawPayload: rawPayload,
    );
  }
}

@freezed
abstract class EvmSwapBuildResponseDto with _$EvmSwapBuildResponseDto {
  const factory EvmSwapBuildResponseDto({
    @JsonKey(
      name: 'chain_id',
      readValue: _readSnakeOrCamel,
      fromJson: _readNullableString,
    )
    String? chainId,
    @JsonKey(fromJson: _readAggregatorName) @Default('') String aggregator,
    @JsonKey(
      name: 'evm_payload',
      readValue: _readSnakeOrCamel,
      fromJson: _readJsonMap,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> evmPayload,
    @JsonKey(
      name: 'aggregator_payload',
      readValue: _readSnakeOrCamel,
      fromJson: _readJsonMap,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> aggregatorPayload,
    @JsonKey(
      name: 'chain_specific',
      readValue: _readSnakeOrCamel,
      fromJson: _readJsonMap,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> chainSpecific,
  }) = _EvmSwapBuildResponseDto;

  factory EvmSwapBuildResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EvmSwapBuildResponseDtoFromJson(json);

  const EvmSwapBuildResponseDto._();

  EvmSwapBuildResult? toModel() {
    final String? resolvedChainId = chainId;
    final EvmSwapPayload? resolvedPayload = EvmSwapPayloadDto.fromJson(
      evmPayload,
    ).toModel(rawPayload: evmPayload);
    if (resolvedChainId == null ||
        aggregator.isEmpty ||
        resolvedPayload == null) {
      return null;
    }
    return EvmSwapBuildResult(
      chainId: resolvedChainId,
      aggregator: aggregator,
      evmPayload: resolvedPayload,
      aggregatorPayload: aggregatorPayload,
      chainSpecific: chainSpecific,
    );
  }
}
