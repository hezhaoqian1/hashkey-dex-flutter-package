import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'evm_token_info_api.dart';

part 'evm_token_info_dto.freezed.dart';
part 'evm_token_info_dto.g.dart';

String? _evmTokenInfoReadNullableString(Object? value) {
  if (value is! String) {
    return null;
  }
  final String trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

int? _evmTokenInfoReadNullableInt(Object? value) {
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

Decimal _evmTokenInfoReadDecimal(Object? value) {
  if (value is num) {
    return Decimal.tryParse(value.toString()) ?? Decimal.zero;
  }
  if (value is String) {
    return Decimal.tryParse(value.trim()) ?? Decimal.zero;
  }
  return Decimal.zero;
}

@freezed
abstract class EvmTokenInfoDto with _$EvmTokenInfoDto {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory EvmTokenInfoDto({
    @JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)
    String? tokenAddress,
    @JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString)
    String? tokenSymbol,
    @JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString)
    String? tokenName,
    @JsonKey(fromJson: _evmTokenInfoReadNullableInt) int? decimals,
    @JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString)
    String? oracleAddress,
    @JsonKey(fromJson: _evmTokenInfoReadNullableString) String? tokenIcon,
  }) = _EvmTokenInfoDto;

  factory EvmTokenInfoDto.fromJson(Map<String, dynamic> json) =>
      _$EvmTokenInfoDtoFromJson(json);

  const EvmTokenInfoDto._();

  EvmTokenInfo? toModel({required String fallbackTokenAddress}) {
    final String tokenAddress =
        this.tokenAddress ?? fallbackTokenAddress.trim();
    if (tokenAddress.isEmpty) {
      return null;
    }

    final String symbol = tokenSymbol ?? tokenAddress;
    final String name = tokenName ?? symbol;
    final int resolvedDecimals = switch (decimals) {
      null => 0,
      final int value when value < 0 => 0,
      final int value => value,
    };

    return EvmTokenInfo(
      tokenAddress: tokenAddress,
      symbol: symbol,
      name: name,
      decimals: resolvedDecimals,
      oracleAddress: oracleAddress,
      tokenIcon: tokenIcon,
    );
  }
}

@freezed
abstract class EvmTokenInfoBatchItemDto with _$EvmTokenInfoBatchItemDto {
  const factory EvmTokenInfoBatchItemDto({
    @JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)
    String? tokenAddress,
    EvmTokenInfoDto? info,
  }) = _EvmTokenInfoBatchItemDto;

  factory EvmTokenInfoBatchItemDto.fromJson(Map<String, dynamic> json) =>
      _$EvmTokenInfoBatchItemDtoFromJson(json);

  const EvmTokenInfoBatchItemDto._();

  EvmTokenInfo? toModel() {
    return (info ?? const EvmTokenInfoDto()).toModel(
      fallbackTokenAddress: tokenAddress ?? '',
    );
  }
}

@freezed
abstract class EvmMarketDataPointDto with _$EvmMarketDataPointDto {
  const factory EvmMarketDataPointDto({
    @JsonKey(fromJson: _evmTokenInfoReadNullableString) String? address,
    @JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal)
    required Decimal priceUsd,
  }) = _EvmMarketDataPointDto;

  factory EvmMarketDataPointDto.fromJson(Map<String, dynamic> json) =>
      _$EvmMarketDataPointDtoFromJson(json);

  const EvmMarketDataPointDto._();

  MapEntry<String, Decimal>? toEntry() {
    final String? normalizedAddress = address?.trim();
    if (normalizedAddress == null || normalizedAddress.isEmpty) {
      return null;
    }
    return MapEntry<String, Decimal>(normalizedAddress, priceUsd);
  }
}
