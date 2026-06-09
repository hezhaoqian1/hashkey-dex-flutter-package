// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evm_token_info_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvmTokenInfoDto _$EvmTokenInfoDtoFromJson(Map<String, dynamic> json) =>
    _EvmTokenInfoDto(
      tokenAddress: _evmTokenInfoReadNullableString(json['token_address']),
      tokenSymbol: _evmTokenInfoReadNullableString(json['token_symbol']),
      tokenName: _evmTokenInfoReadNullableString(json['token_name']),
      decimals: _evmTokenInfoReadNullableInt(json['decimals']),
      oracleAddress: _evmTokenInfoReadNullableString(json['oracle_addr']),
      tokenIcon: _evmTokenInfoReadNullableString(json['token_icon']),
    );

Map<String, dynamic> _$EvmTokenInfoDtoToJson(_EvmTokenInfoDto instance) =>
    <String, dynamic>{
      'token_address': instance.tokenAddress,
      'token_symbol': instance.tokenSymbol,
      'token_name': instance.tokenName,
      'decimals': instance.decimals,
      'oracle_addr': instance.oracleAddress,
      'token_icon': instance.tokenIcon,
    };

_EvmTokenInfoBatchItemDto _$EvmTokenInfoBatchItemDtoFromJson(
  Map<String, dynamic> json,
) => _EvmTokenInfoBatchItemDto(
  tokenAddress: _evmTokenInfoReadNullableString(json['token_address']),
  info: json['info'] == null
      ? null
      : EvmTokenInfoDto.fromJson(json['info'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EvmTokenInfoBatchItemDtoToJson(
  _EvmTokenInfoBatchItemDto instance,
) => <String, dynamic>{
  'token_address': instance.tokenAddress,
  'info': instance.info,
};

_EvmMarketDataPointDto _$EvmMarketDataPointDtoFromJson(
  Map<String, dynamic> json,
) => _EvmMarketDataPointDto(
  address: _evmTokenInfoReadNullableString(json['address']),
  priceUsd: _evmTokenInfoReadDecimal(json['price_usd']),
);

Map<String, dynamic> _$EvmMarketDataPointDtoToJson(
  _EvmMarketDataPointDto instance,
) => <String, dynamic>{
  'address': instance.address,
  'price_usd': instance.priceUsd,
};
