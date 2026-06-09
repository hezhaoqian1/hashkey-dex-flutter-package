// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solana_owned_token_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SolanaOwnedTokenDto _$SolanaOwnedTokenDtoFromJson(Map<String, dynamic> json) =>
    _SolanaOwnedTokenDto(
      tokenAddress: _solanaOwnedTokenReadNullableString(json['token_address']),
      tokenSymbol: _solanaOwnedTokenReadNullableString(json['token_symbol']),
      tokenName: _solanaOwnedTokenReadNullableString(json['token_name']),
      decimals: _solanaOwnedTokenReadNullableInt(json['decimals']),
      amount: _solanaOwnedTokenReadDecimal(json['amount']),
      isNative: json['is_native'] == null
          ? false
          : _solanaOwnedTokenReadBool(json['is_native']),
      oracleAddress: _solanaOwnedTokenReadNullableString(json['oracle_addr']),
      tokenIcon: _solanaOwnedTokenReadNullableString(json['token_icon']),
    );

Map<String, dynamic> _$SolanaOwnedTokenDtoToJson(
  _SolanaOwnedTokenDto instance,
) => <String, dynamic>{
  'token_address': instance.tokenAddress,
  'token_symbol': instance.tokenSymbol,
  'token_name': instance.tokenName,
  'decimals': instance.decimals,
  'amount': _solanaOwnedTokenWriteDecimal(instance.amount),
  'is_native': instance.isNative,
  'oracle_addr': instance.oracleAddress,
  'token_icon': instance.tokenIcon,
};
