// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asset_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DexAsset {

@JsonKey(fromJson: _dexAssetReadId) String get id;@JsonKey(fromJson: _dexAssetReadSymbol) String get symbol;@JsonKey(fromJson: _dexAssetReadName) String get name;@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) Decimal get priceUsd;@JsonKey(fromJson: _dexAssetReadBool) bool get hasPrice;@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) Decimal get balance;@JsonKey(fromJson: _dexAssetReadNullableString) String? get balanceBaseUnits;@JsonKey(fromJson: _dexAssetReadChainKey) String get chainKey;@JsonKey(fromJson: _dexAssetReadNullableString) String? get contractAddress;@JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString) String? get iconUrl;@JsonKey(fromJson: _dexAssetReadInt) int get decimals;@JsonKey(fromJson: _dexAssetReadBool) bool get isNative;
/// Create a copy of DexAsset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexAssetCopyWith<DexAsset> get copyWith => _$DexAssetCopyWithImpl<DexAsset>(this as DexAsset, _$identity);

  /// Serializes this DexAsset to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexAsset&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.hasPrice, hasPrice) || other.hasPrice == hasPrice)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.balanceBaseUnits, balanceBaseUnits) || other.balanceBaseUnits == balanceBaseUnits)&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.contractAddress, contractAddress) || other.contractAddress == contractAddress)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.isNative, isNative) || other.isNative == isNative));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,symbol,name,priceUsd,hasPrice,balance,balanceBaseUnits,chainKey,contractAddress,iconUrl,decimals,isNative);

@override
String toString() {
  return 'DexAsset(id: $id, symbol: $symbol, name: $name, priceUsd: $priceUsd, hasPrice: $hasPrice, balance: $balance, balanceBaseUnits: $balanceBaseUnits, chainKey: $chainKey, contractAddress: $contractAddress, iconUrl: $iconUrl, decimals: $decimals, isNative: $isNative)';
}


}

/// @nodoc
abstract mixin class $DexAssetCopyWith<$Res>  {
  factory $DexAssetCopyWith(DexAsset value, $Res Function(DexAsset) _then) = _$DexAssetCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _dexAssetReadId) String id,@JsonKey(fromJson: _dexAssetReadSymbol) String symbol,@JsonKey(fromJson: _dexAssetReadName) String name,@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) Decimal priceUsd,@JsonKey(fromJson: _dexAssetReadBool) bool hasPrice,@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) Decimal balance,@JsonKey(fromJson: _dexAssetReadNullableString) String? balanceBaseUnits,@JsonKey(fromJson: _dexAssetReadChainKey) String chainKey,@JsonKey(fromJson: _dexAssetReadNullableString) String? contractAddress,@JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString) String? iconUrl,@JsonKey(fromJson: _dexAssetReadInt) int decimals,@JsonKey(fromJson: _dexAssetReadBool) bool isNative
});




}
/// @nodoc
class _$DexAssetCopyWithImpl<$Res>
    implements $DexAssetCopyWith<$Res> {
  _$DexAssetCopyWithImpl(this._self, this._then);

  final DexAsset _self;
  final $Res Function(DexAsset) _then;

/// Create a copy of DexAsset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? priceUsd = null,Object? hasPrice = null,Object? balance = null,Object? balanceBaseUnits = freezed,Object? chainKey = null,Object? contractAddress = freezed,Object? iconUrl = freezed,Object? decimals = null,Object? isNative = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,hasPrice: null == hasPrice ? _self.hasPrice : hasPrice // ignore: cast_nullable_to_non_nullable
as bool,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Decimal,balanceBaseUnits: freezed == balanceBaseUnits ? _self.balanceBaseUnits : balanceBaseUnits // ignore: cast_nullable_to_non_nullable
as String?,chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,contractAddress: freezed == contractAddress ? _self.contractAddress : contractAddress // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DexAsset].
extension DexAssetPatterns on DexAsset {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexAsset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexAsset() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexAsset value)  $default,){
final _that = this;
switch (_that) {
case _DexAsset():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexAsset value)?  $default,){
final _that = this;
switch (_that) {
case _DexAsset() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _dexAssetReadId)  String id, @JsonKey(fromJson: _dexAssetReadSymbol)  String symbol, @JsonKey(fromJson: _dexAssetReadName)  String name, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)  Decimal priceUsd, @JsonKey(fromJson: _dexAssetReadBool)  bool hasPrice, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)  Decimal balance, @JsonKey(fromJson: _dexAssetReadNullableString)  String? balanceBaseUnits, @JsonKey(fromJson: _dexAssetReadChainKey)  String chainKey, @JsonKey(fromJson: _dexAssetReadNullableString)  String? contractAddress, @JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString)  String? iconUrl, @JsonKey(fromJson: _dexAssetReadInt)  int decimals, @JsonKey(fromJson: _dexAssetReadBool)  bool isNative)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexAsset() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.priceUsd,_that.hasPrice,_that.balance,_that.balanceBaseUnits,_that.chainKey,_that.contractAddress,_that.iconUrl,_that.decimals,_that.isNative);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _dexAssetReadId)  String id, @JsonKey(fromJson: _dexAssetReadSymbol)  String symbol, @JsonKey(fromJson: _dexAssetReadName)  String name, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)  Decimal priceUsd, @JsonKey(fromJson: _dexAssetReadBool)  bool hasPrice, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)  Decimal balance, @JsonKey(fromJson: _dexAssetReadNullableString)  String? balanceBaseUnits, @JsonKey(fromJson: _dexAssetReadChainKey)  String chainKey, @JsonKey(fromJson: _dexAssetReadNullableString)  String? contractAddress, @JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString)  String? iconUrl, @JsonKey(fromJson: _dexAssetReadInt)  int decimals, @JsonKey(fromJson: _dexAssetReadBool)  bool isNative)  $default,) {final _that = this;
switch (_that) {
case _DexAsset():
return $default(_that.id,_that.symbol,_that.name,_that.priceUsd,_that.hasPrice,_that.balance,_that.balanceBaseUnits,_that.chainKey,_that.contractAddress,_that.iconUrl,_that.decimals,_that.isNative);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _dexAssetReadId)  String id, @JsonKey(fromJson: _dexAssetReadSymbol)  String symbol, @JsonKey(fromJson: _dexAssetReadName)  String name, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)  Decimal priceUsd, @JsonKey(fromJson: _dexAssetReadBool)  bool hasPrice, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal)  Decimal balance, @JsonKey(fromJson: _dexAssetReadNullableString)  String? balanceBaseUnits, @JsonKey(fromJson: _dexAssetReadChainKey)  String chainKey, @JsonKey(fromJson: _dexAssetReadNullableString)  String? contractAddress, @JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString)  String? iconUrl, @JsonKey(fromJson: _dexAssetReadInt)  int decimals, @JsonKey(fromJson: _dexAssetReadBool)  bool isNative)?  $default,) {final _that = this;
switch (_that) {
case _DexAsset() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.priceUsd,_that.hasPrice,_that.balance,_that.balanceBaseUnits,_that.chainKey,_that.contractAddress,_that.iconUrl,_that.decimals,_that.isNative);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _DexAsset implements DexAsset {
  const _DexAsset({@JsonKey(fromJson: _dexAssetReadId) required this.id, @JsonKey(fromJson: _dexAssetReadSymbol) required this.symbol, @JsonKey(fromJson: _dexAssetReadName) required this.name, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) required this.priceUsd, @JsonKey(fromJson: _dexAssetReadBool) this.hasPrice = true, @JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) required this.balance, @JsonKey(fromJson: _dexAssetReadNullableString) this.balanceBaseUnits, @JsonKey(fromJson: _dexAssetReadChainKey) this.chainKey = DexAssetChainKeys.hskMainnet, @JsonKey(fromJson: _dexAssetReadNullableString) this.contractAddress, @JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString) this.iconUrl, @JsonKey(fromJson: _dexAssetReadInt) this.decimals = 18, @JsonKey(fromJson: _dexAssetReadBool) this.isNative = false});
  factory _DexAsset.fromJson(Map<String, dynamic> json) => _$DexAssetFromJson(json);

@override@JsonKey(fromJson: _dexAssetReadId) final  String id;
@override@JsonKey(fromJson: _dexAssetReadSymbol) final  String symbol;
@override@JsonKey(fromJson: _dexAssetReadName) final  String name;
@override@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) final  Decimal priceUsd;
@override@JsonKey(fromJson: _dexAssetReadBool) final  bool hasPrice;
@override@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) final  Decimal balance;
@override@JsonKey(fromJson: _dexAssetReadNullableString) final  String? balanceBaseUnits;
@override@JsonKey(fromJson: _dexAssetReadChainKey) final  String chainKey;
@override@JsonKey(fromJson: _dexAssetReadNullableString) final  String? contractAddress;
@override@JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString) final  String? iconUrl;
@override@JsonKey(fromJson: _dexAssetReadInt) final  int decimals;
@override@JsonKey(fromJson: _dexAssetReadBool) final  bool isNative;

/// Create a copy of DexAsset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexAssetCopyWith<_DexAsset> get copyWith => __$DexAssetCopyWithImpl<_DexAsset>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DexAssetToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexAsset&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.hasPrice, hasPrice) || other.hasPrice == hasPrice)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.balanceBaseUnits, balanceBaseUnits) || other.balanceBaseUnits == balanceBaseUnits)&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.contractAddress, contractAddress) || other.contractAddress == contractAddress)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.isNative, isNative) || other.isNative == isNative));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,symbol,name,priceUsd,hasPrice,balance,balanceBaseUnits,chainKey,contractAddress,iconUrl,decimals,isNative);

@override
String toString() {
  return 'DexAsset(id: $id, symbol: $symbol, name: $name, priceUsd: $priceUsd, hasPrice: $hasPrice, balance: $balance, balanceBaseUnits: $balanceBaseUnits, chainKey: $chainKey, contractAddress: $contractAddress, iconUrl: $iconUrl, decimals: $decimals, isNative: $isNative)';
}


}

/// @nodoc
abstract mixin class _$DexAssetCopyWith<$Res> implements $DexAssetCopyWith<$Res> {
  factory _$DexAssetCopyWith(_DexAsset value, $Res Function(_DexAsset) _then) = __$DexAssetCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _dexAssetReadId) String id,@JsonKey(fromJson: _dexAssetReadSymbol) String symbol,@JsonKey(fromJson: _dexAssetReadName) String name,@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) Decimal priceUsd,@JsonKey(fromJson: _dexAssetReadBool) bool hasPrice,@JsonKey(fromJson: _dexAssetReadDecimal, toJson: _dexAssetWriteDecimal) Decimal balance,@JsonKey(fromJson: _dexAssetReadNullableString) String? balanceBaseUnits,@JsonKey(fromJson: _dexAssetReadChainKey) String chainKey,@JsonKey(fromJson: _dexAssetReadNullableString) String? contractAddress,@JsonKey(name: 'token_icon', fromJson: _dexAssetReadNullableString) String? iconUrl,@JsonKey(fromJson: _dexAssetReadInt) int decimals,@JsonKey(fromJson: _dexAssetReadBool) bool isNative
});




}
/// @nodoc
class __$DexAssetCopyWithImpl<$Res>
    implements _$DexAssetCopyWith<$Res> {
  __$DexAssetCopyWithImpl(this._self, this._then);

  final _DexAsset _self;
  final $Res Function(_DexAsset) _then;

/// Create a copy of DexAsset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? priceUsd = null,Object? hasPrice = null,Object? balance = null,Object? balanceBaseUnits = freezed,Object? chainKey = null,Object? contractAddress = freezed,Object? iconUrl = freezed,Object? decimals = null,Object? isNative = null,}) {
  return _then(_DexAsset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,hasPrice: null == hasPrice ? _self.hasPrice : hasPrice // ignore: cast_nullable_to_non_nullable
as bool,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as Decimal,balanceBaseUnits: freezed == balanceBaseUnits ? _self.balanceBaseUnits : balanceBaseUnits // ignore: cast_nullable_to_non_nullable
as String?,chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,contractAddress: freezed == contractAddress ? _self.contractAddress : contractAddress // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
