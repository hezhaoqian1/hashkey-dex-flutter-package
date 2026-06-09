// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'solana_token_market_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SolanaTokenInfoDto _$SolanaTokenInfoDtoFromJson(Map<String, dynamic> json) =>
    _SolanaTokenInfoDto(
      tokenAddress: _solanaTokenMarketReadNullableString(json['token_address']),
      tokenSymbol: _solanaTokenMarketReadNullableString(json['token_symbol']),
      tokenName: _solanaTokenMarketReadNullableString(json['token_name']),
      decimals: _solanaTokenMarketReadNullableInt(json['decimals']),
      oracleAddress: _solanaTokenMarketReadNullableString(json['oracle_addr']),
      tokenIcon: _solanaTokenMarketReadNullableString(json['token_icon']),
    );

Map<String, dynamic> _$SolanaTokenInfoDtoToJson(_SolanaTokenInfoDto instance) =>
    <String, dynamic>{
      'token_address': instance.tokenAddress,
      'token_symbol': instance.tokenSymbol,
      'token_name': instance.tokenName,
      'decimals': instance.decimals,
      'oracle_addr': instance.oracleAddress,
      'token_icon': instance.tokenIcon,
    };

_SolanaTokenInfoBatchItemDto _$SolanaTokenInfoBatchItemDtoFromJson(
  Map<String, dynamic> json,
) => _SolanaTokenInfoBatchItemDto(
  tokenAddress: _solanaTokenMarketReadNullableString(json['token_address']),
  info: json['info'] == null
      ? null
      : SolanaTokenInfoDto.fromJson(json['info'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SolanaTokenInfoBatchItemDtoToJson(
  _SolanaTokenInfoBatchItemDto instance,
) => <String, dynamic>{
  'token_address': instance.tokenAddress,
  'info': instance.info,
};

_SolanaMarketDataPointDto _$SolanaMarketDataPointDtoFromJson(
  Map<String, dynamic> json,
) => _SolanaMarketDataPointDto(
  address: _solanaTokenMarketReadNullableString(json['address']),
  priceUsd: _solanaTokenMarketReadDecimal(json['price_usd']),
);

Map<String, dynamic> _$SolanaMarketDataPointDtoToJson(
  _SolanaMarketDataPointDto instance,
) => <String, dynamic>{
  'address': instance.address,
  'price_usd': _solanaTokenMarketWriteDecimal(instance.priceUsd),
};
