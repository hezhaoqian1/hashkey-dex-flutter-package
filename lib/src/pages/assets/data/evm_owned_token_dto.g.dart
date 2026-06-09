// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evm_owned_token_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvmOwnedTokenDto _$EvmOwnedTokenDtoFromJson(Map<String, dynamic> json) =>
    _EvmOwnedTokenDto(
      tokenAddress: _evmOwnedTokenReadNullableString(json['token_address']),
      tokenSymbol: _evmOwnedTokenReadNullableString(json['token_symbol']),
      tokenName: _evmOwnedTokenReadNullableString(json['token_name']),
      decimals: _evmOwnedTokenReadNullableInt(json['decimals']),
      amount: _evmOwnedTokenReadDecimal(json['amount']),
      isNative: json['is_native'] == null
          ? false
          : _evmOwnedTokenReadBool(json['is_native']),
      oracleAddress: _evmOwnedTokenReadNullableString(json['oracle_addr']),
      tokenIcon: _evmOwnedTokenReadNullableString(json['token_icon']),
      priceUsd: _evmOwnedTokenReadNullableDecimal(json['price_usd']),
      valueUsd: _evmOwnedTokenReadNullableDecimal(json['value_usd']),
      source: _evmOwnedTokenReadNullableString(json['source']),
    );

Map<String, dynamic> _$EvmOwnedTokenDtoToJson(_EvmOwnedTokenDto instance) =>
    <String, dynamic>{
      'token_address': instance.tokenAddress,
      'token_symbol': instance.tokenSymbol,
      'token_name': instance.tokenName,
      'decimals': instance.decimals,
      'amount': _evmOwnedTokenWriteDecimal(instance.amount),
      'is_native': instance.isNative,
      'oracle_addr': instance.oracleAddress,
      'token_icon': instance.tokenIcon,
      'price_usd': _evmOwnedTokenWriteNullableDecimal(instance.priceUsd),
      'value_usd': _evmOwnedTokenWriteNullableDecimal(instance.valueUsd),
      'source': instance.source,
    };
