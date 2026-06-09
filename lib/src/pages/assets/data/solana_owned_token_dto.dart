import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'solana_tokens_by_owner_api.dart';

part 'solana_owned_token_dto.freezed.dart';
part 'solana_owned_token_dto.g.dart';

String? _solanaOwnedTokenReadNullableString(Object? value) {
  if (value is! String) {
    return null;
  }
  final String trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

Decimal _solanaOwnedTokenReadDecimal(Object? value) {
  if (value is num) {
    return Decimal.parse(value.toString());
  }
  if (value is String) {
    return Decimal.tryParse(value.trim()) ?? Decimal.zero;
  }
  return Decimal.zero;
}

String _solanaOwnedTokenWriteDecimal(Decimal value) {
  return value.toString();
}

int? _solanaOwnedTokenReadNullableInt(Object? value) {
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

bool _solanaOwnedTokenReadBool(Object? value) {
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
abstract class SolanaOwnedTokenDto with _$SolanaOwnedTokenDto {
  const factory SolanaOwnedTokenDto({
    @JsonKey(
      name: 'token_address',
      fromJson: _solanaOwnedTokenReadNullableString,
    )
    String? tokenAddress,
    @JsonKey(
      name: 'token_symbol',
      fromJson: _solanaOwnedTokenReadNullableString,
    )
    String? tokenSymbol,
    @JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString)
    String? tokenName,
    @JsonKey(fromJson: _solanaOwnedTokenReadNullableInt) int? decimals,
    @JsonKey(
      fromJson: _solanaOwnedTokenReadDecimal,
      toJson: _solanaOwnedTokenWriteDecimal,
    )
    required Decimal amount,
    @JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool)
    @Default(false)
    bool isNative,
    @JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString)
    String? oracleAddress,
    @JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString)
    String? tokenIcon,
  }) = _SolanaOwnedTokenDto;

  factory SolanaOwnedTokenDto.fromJson(Map<String, dynamic> json) =>
      _$SolanaOwnedTokenDtoFromJson(json);

  const SolanaOwnedTokenDto._();

  SolanaOwnedToken toModel() {
    final String symbol = tokenSymbol ?? (isNative ? 'SOL' : 'UNKNOWN');
    final String name = tokenName ?? symbol;
    final int resolvedDecimals = switch (decimals) {
      null => isNative ? 9 : 0,
      final int value when value < 0 => isNative ? 9 : 0,
      final int value => value,
    };

    return SolanaOwnedToken(
      tokenAddress: tokenAddress,
      symbol: symbol,
      name: name,
      decimals: resolvedDecimals,
      amount: amount < Decimal.zero ? Decimal.zero : amount,
      isNative: isNative,
      oracleAddress: oracleAddress,
      tokenIcon: tokenIcon,
    );
  }
}
