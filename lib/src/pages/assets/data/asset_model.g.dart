// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DexAsset _$DexAssetFromJson(Map<String, dynamic> json) => _DexAsset(
  id: _dexAssetReadId(json['id']),
  symbol: _dexAssetReadSymbol(json['symbol']),
  name: _dexAssetReadName(json['name']),
  priceUsd: _dexAssetReadDecimal(json['price_usd']),
  hasPrice: json['has_price'] == null
      ? true
      : _dexAssetReadBool(json['has_price']),
  balance: _dexAssetReadDecimal(json['balance']),
  balanceBaseUnits: _dexAssetReadNullableString(json['balance_base_units']),
  chainKey: json['chain_key'] == null
      ? DexAssetChainKeys.hskMainnet
      : _dexAssetReadChainKey(json['chain_key']),
  contractAddress: _dexAssetReadNullableString(json['contract_address']),
  iconUrl: _dexAssetReadNullableString(json['token_icon']),
  decimals: json['decimals'] == null ? 18 : _dexAssetReadInt(json['decimals']),
  isNative: json['is_native'] == null
      ? false
      : _dexAssetReadBool(json['is_native']),
);

Map<String, dynamic> _$DexAssetToJson(_DexAsset instance) => <String, dynamic>{
  'id': instance.id,
  'symbol': instance.symbol,
  'name': instance.name,
  'price_usd': _dexAssetWriteDecimal(instance.priceUsd),
  'has_price': instance.hasPrice,
  'balance': _dexAssetWriteDecimal(instance.balance),
  'balance_base_units': instance.balanceBaseUnits,
  'chain_key': instance.chainKey,
  'contract_address': instance.contractAddress,
  'token_icon': instance.iconUrl,
  'decimals': instance.decimals,
  'is_native': instance.isNative,
};
