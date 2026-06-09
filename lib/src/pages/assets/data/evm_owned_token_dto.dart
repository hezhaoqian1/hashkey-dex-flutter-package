import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'evm_tokens_by_owner_api.dart';

part 'evm_owned_token_dto.freezed.dart';
part 'evm_owned_token_dto.g.dart';

String? _evmOwnedTokenReadNullableString(Object? value) {
  if (value is! String) {
    return null;
  }
  final String trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

Decimal _evmOwnedTokenReadDecimal(Object? value) {
  if (value is num) {
    return Decimal.tryParse(value.toString()) ?? Decimal.zero;
  }
  if (value is String) {
    return Decimal.tryParse(value.trim()) ?? Decimal.zero;
  }
  return Decimal.zero;
}

Decimal? _evmOwnedTokenReadNullableDecimal(Object? value) {
  if (value is num) {
    return Decimal.tryParse(value.toString());
  }
  if (value is String) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return Decimal.tryParse(trimmed);
  }
  return null;
}

String _evmOwnedTokenWriteDecimal(Decimal value) {
  return value.toString();
}

String? _evmOwnedTokenWriteNullableDecimal(Decimal? value) {
  return value?.toString();
}

int? _evmOwnedTokenReadNullableInt(Object? value) {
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

bool _evmOwnedTokenReadBool(Object? value) {
  if (value is bool) {
    return value;
  }
  if (value is num) {
    return value != 0;
  }
  if (value is String) {
    final String normalized = value.trim().toLowerCase();
    return normalized == 'true' || normalized == '1';
  }
  return false;
}

@freezed
abstract class EvmOwnedTokenDto with _$EvmOwnedTokenDto {
  const factory EvmOwnedTokenDto({
    @JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString)
    String? tokenAddress,
    @JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString)
    String? tokenSymbol,
    @JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString)
    String? tokenName,
    @JsonKey(fromJson: _evmOwnedTokenReadNullableInt) int? decimals,
    @JsonKey(
      fromJson: _evmOwnedTokenReadDecimal,
      toJson: _evmOwnedTokenWriteDecimal,
    )
    required Decimal amount,
    @JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool)
    @Default(false)
    bool isNative,
    @JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString)
    String? oracleAddress,
    @JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString)
    String? tokenIcon,
    @JsonKey(
      name: 'price_usd',
      fromJson: _evmOwnedTokenReadNullableDecimal,
      toJson: _evmOwnedTokenWriteNullableDecimal,
    )
    Decimal? priceUsd,
    @JsonKey(
      name: 'value_usd',
      fromJson: _evmOwnedTokenReadNullableDecimal,
      toJson: _evmOwnedTokenWriteNullableDecimal,
    )
    Decimal? valueUsd,
    @JsonKey(fromJson: _evmOwnedTokenReadNullableString) String? source,
  }) = _EvmOwnedTokenDto;

  factory EvmOwnedTokenDto.fromJson(Map<String, dynamic> json) =>
      _$EvmOwnedTokenDtoFromJson(json);

  const EvmOwnedTokenDto._();

  EvmOwnedToken toModel() {
    final String symbol = tokenSymbol ?? 'UNKNOWN';
    final String name = tokenName ?? symbol;
    final int resolvedDecimals = switch (decimals) {
      null => isNative ? 18 : 0,
      final int value when value < 0 => isNative ? 18 : 0,
      final int value => value,
    };

    return EvmOwnedToken(
      tokenAddress: tokenAddress,
      symbol: symbol,
      name: name,
      decimals: resolvedDecimals,
      amount: amount < Decimal.zero ? Decimal.zero : amount,
      isNative: isNative,
      oracleAddress: oracleAddress,
      tokenIcon: tokenIcon,
      priceUsd: priceUsd,
      valueUsd: valueUsd,
      source: source,
    );
  }
}
