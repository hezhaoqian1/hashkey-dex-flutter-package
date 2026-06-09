import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'asset_chain_keys.dart';

part 'asset_model.freezed.dart';
part 'asset_model.g.dart';

Map<String, dynamic> _normalizeDexAssetJson(Map<String, dynamic> json) {
  final Map<String, dynamic> normalized = Map<String, dynamic>.from(json);

  void copyAlias(String canonical, String alias) {
    if (!normalized.containsKey(canonical) && normalized.containsKey(alias)) {
      normalized[canonical] = normalized[alias];
    }
  }

  copyAlias('price_usd', 'priceUsd');
  copyAlias('balance_base_units', 'balanceBaseUnits');
  copyAlias('chain_key', 'chainKey');
  copyAlias('contract_address', 'contractAddress');
  copyAlias('token_icon', 'iconUrl');
  copyAlias('is_native', 'isNative');
  copyAlias('has_price', 'hasPrice');

  if (!normalized.containsKey('has_price') || normalized['has_price'] == null) {
    normalized['has_price'] = _dexAssetHasPriceValue(normalized['price_usd']);
  }

  return normalized;
}

String _dexAssetReadId(Object? value) {
  return _dexAssetReadRequiredString(value, fallback: 'unknown');
}

String _dexAssetReadSymbol(Object? value) {
  return _dexAssetReadRequiredString(value, fallback: 'UNKNOWN');
}

String _dexAssetReadName(Object? value) {
  return _dexAssetReadRequiredString(value, fallback: 'Unknown Asset');
}

String _dexAssetReadRequiredString(Object? value, {required String fallback}) {
  if (value is String) {
    final String trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      return trimmed;
    }
  }
  return fallback;
}

String? _dexAssetReadNullableString(Object? value) {
  if (value is! String) {
    return null;
  }
  final String trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

Decimal _dexAssetReadDecimal(Object? value) {
  if (value is num) {
    return Decimal.parse(value.toString());
  }
  if (value is String) {
    return Decimal.tryParse(value.trim()) ?? Decimal.zero;
  }
  return Decimal.zero;
}

String _dexAssetWriteDecimal(Decimal value) {
  return value.toString();
}

String _dexAssetReadChainKey(Object? value) {
  return _dexAssetReadRequiredString(
    value,
    fallback: DexAssetChainKeys.hskMainnet,
  );
}

int _dexAssetReadInt(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value is String) {
    return int.tryParse(value.trim()) ?? 18;
  }
  return 18;
}

bool _dexAssetReadBool(Object? value) {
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

bool _dexAssetHasPriceValue(Object? value) {
  if (value is num) {
    return Decimal.tryParse(value.toString()) != null;
  }
  if (value is String) {
    return Decimal.tryParse(value.trim()) != null;
  }
  return false;
}

@freezed
abstract class DexAsset with _$DexAsset {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory DexAsset({
    @JsonKey(fromJson: _dexAssetReadId) required String id,
    @JsonKey(fromJson: _dexAssetReadSymbol) required String symbol,
    @JsonKey(fromJson: _dexAssetReadName) required String name,
    @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)
    required Decimal priceUsd,
    @JsonKey(fromJson: _dexAssetReadBool) @Default(true) bool hasPrice,
    @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)
    required Decimal balance,
    @JsonKey(fromJson: _dexAssetReadNullableString) String? balanceBaseUnits,
    @JsonKey(fromJson: _dexAssetReadChainKey)
    @Default(DexAssetChainKeys.hskMainnet)
    String chainKey,
    @JsonKey(fromJson: _dexAssetReadNullableString) String? contractAddress,
    @JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString)
    String? iconUrl,
    @JsonKey(fromJson: _dexAssetReadInt) @Default(18) int decimals,
    @JsonKey(fromJson: _dexAssetReadBool) @Default(false) bool isNative,
  }) = _DexAsset;

  factory DexAsset.fromJson(Map<String, dynamic> json) =>
      _$DexAssetFromJson(_normalizeDexAssetJson(json));
}
