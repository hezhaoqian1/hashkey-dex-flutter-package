import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'solana_token_market_api.dart';

part 'solana_token_market_dto.freezed.dart';
part 'solana_token_market_dto.g.dart';

String? _solanaTokenMarketReadNullableString(Object? value) {
  if (value is! String) {
    return null;
  }
  final String trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

int? _solanaTokenMarketReadNullableInt(Object? value) {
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

Decimal _solanaTokenMarketReadDecimal(Object? value) {
  if (value is num) {
    return Decimal.parse(value.toString());
  }
  if (value is String) {
    return Decimal.tryParse(value.trim()) ?? Decimal.zero;
  }
  return Decimal.zero;
}

String _solanaTokenMarketWriteDecimal(Decimal value) {
  return value.toString();
}

@freezed
abstract class SolanaTokenInfoDto with _$SolanaTokenInfoDto {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory SolanaTokenInfoDto({
    @JsonKey(
      name: 'token_address',
      fromJson: _solanaTokenMarketReadNullableString,
    )
    String? tokenAddress,
    @JsonKey(
      name: 'token_symbol',
      fromJson: _solanaTokenMarketReadNullableString,
    )
    String? tokenSymbol,
    @JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString)
    String? tokenName,
    @JsonKey(fromJson: _solanaTokenMarketReadNullableInt) int? decimals,
    @JsonKey(
      name: 'oracle_addr',
      fromJson: _solanaTokenMarketReadNullableString,
    )
    String? oracleAddress,
    @JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? tokenIcon,
  }) = _SolanaTokenInfoDto;

  factory SolanaTokenInfoDto.fromJson(Map<String, dynamic> json) =>
      _$SolanaTokenInfoDtoFromJson(json);

  const SolanaTokenInfoDto._();

  SolanaTokenInfo? toModel({required String fallbackTokenAddress}) {
    final String tokenAddress = tokenAddressOrFallback(fallbackTokenAddress);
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

    return SolanaTokenInfo(
      tokenAddress: tokenAddress,
      symbol: symbol,
      name: name,
      decimals: resolvedDecimals,
      oracleAddress: oracleAddress,
      tokenIcon: tokenIcon,
    );
  }

  String tokenAddressOrFallback(String fallbackTokenAddress) {
    return tokenAddress ?? fallbackTokenAddress.trim();
  }
}

@freezed
abstract class SolanaTokenInfoBatchItemDto with _$SolanaTokenInfoBatchItemDto {
  const factory SolanaTokenInfoBatchItemDto({
    @JsonKey(
      name: 'token_address',
      fromJson: _solanaTokenMarketReadNullableString,
    )
    String? tokenAddress,
    SolanaTokenInfoDto? info,
  }) = _SolanaTokenInfoBatchItemDto;

  factory SolanaTokenInfoBatchItemDto.fromJson(Map<String, dynamic> json) =>
      _$SolanaTokenInfoBatchItemDtoFromJson(json);

  const SolanaTokenInfoBatchItemDto._();

  SolanaTokenInfo? toModel() {
    return (info ?? const SolanaTokenInfoDto()).toModel(
      fallbackTokenAddress: tokenAddress ?? '',
    );
  }
}

@freezed
abstract class SolanaMarketDataPointDto with _$SolanaMarketDataPointDto {
  const factory SolanaMarketDataPointDto({
    @JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? address,
    @JsonKey(
      name: 'price_usd',
      fromJson: _solanaTokenMarketReadDecimal,
      toJson: _solanaTokenMarketWriteDecimal,
    )
    required Decimal priceUsd,
  }) = _SolanaMarketDataPointDto;

  factory SolanaMarketDataPointDto.fromJson(Map<String, dynamic> json) =>
      _$SolanaMarketDataPointDtoFromJson(json);

  const SolanaMarketDataPointDto._();

  MapEntry<String, Decimal>? toEntry() {
    if (address == null) {
      return null;
    }
    return MapEntry<String, Decimal>(address!, priceUsd);
  }
}
