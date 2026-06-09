// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_token_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EvmTokenDefinition {

 String get id; String get symbol; String get name; int get decimals; Decimal get priceUsd; bool get hasPrice; String? get contractAddress; String? get iconUrl; bool get isNative;
/// Create a copy of EvmTokenDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmTokenDefinitionCopyWith<EvmTokenDefinition> get copyWith => _$EvmTokenDefinitionCopyWithImpl<EvmTokenDefinition>(this as EvmTokenDefinition, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmTokenDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.hasPrice, hasPrice) || other.hasPrice == hasPrice)&&(identical(other.contractAddress, contractAddress) || other.contractAddress == contractAddress)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.isNative, isNative) || other.isNative == isNative));
}


@override
int get hashCode => Object.hash(runtimeType,id,symbol,name,decimals,priceUsd,hasPrice,contractAddress,iconUrl,isNative);

@override
String toString() {
  return 'EvmTokenDefinition(id: $id, symbol: $symbol, name: $name, decimals: $decimals, priceUsd: $priceUsd, hasPrice: $hasPrice, contractAddress: $contractAddress, iconUrl: $iconUrl, isNative: $isNative)';
}


}

/// @nodoc
abstract mixin class $EvmTokenDefinitionCopyWith<$Res>  {
  factory $EvmTokenDefinitionCopyWith(EvmTokenDefinition value, $Res Function(EvmTokenDefinition) _then) = _$EvmTokenDefinitionCopyWithImpl;
@useResult
$Res call({
 String id, String symbol, String name, int decimals, Decimal priceUsd, bool hasPrice, String? contractAddress, String? iconUrl, bool isNative
});




}
/// @nodoc
class _$EvmTokenDefinitionCopyWithImpl<$Res>
    implements $EvmTokenDefinitionCopyWith<$Res> {
  _$EvmTokenDefinitionCopyWithImpl(this._self, this._then);

  final EvmTokenDefinition _self;
  final $Res Function(EvmTokenDefinition) _then;

/// Create a copy of EvmTokenDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? decimals = null,Object? priceUsd = null,Object? hasPrice = null,Object? contractAddress = freezed,Object? iconUrl = freezed,Object? isNative = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,hasPrice: null == hasPrice ? _self.hasPrice : hasPrice // ignore: cast_nullable_to_non_nullable
as bool,contractAddress: freezed == contractAddress ? _self.contractAddress : contractAddress // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmTokenDefinition].
extension EvmTokenDefinitionPatterns on EvmTokenDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmTokenDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmTokenDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmTokenDefinition value)  $default,){
final _that = this;
switch (_that) {
case _EvmTokenDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmTokenDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _EvmTokenDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String symbol,  String name,  int decimals,  Decimal priceUsd,  bool hasPrice,  String? contractAddress,  String? iconUrl,  bool isNative)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmTokenDefinition() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.decimals,_that.priceUsd,_that.hasPrice,_that.contractAddress,_that.iconUrl,_that.isNative);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String symbol,  String name,  int decimals,  Decimal priceUsd,  bool hasPrice,  String? contractAddress,  String? iconUrl,  bool isNative)  $default,) {final _that = this;
switch (_that) {
case _EvmTokenDefinition():
return $default(_that.id,_that.symbol,_that.name,_that.decimals,_that.priceUsd,_that.hasPrice,_that.contractAddress,_that.iconUrl,_that.isNative);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String symbol,  String name,  int decimals,  Decimal priceUsd,  bool hasPrice,  String? contractAddress,  String? iconUrl,  bool isNative)?  $default,) {final _that = this;
switch (_that) {
case _EvmTokenDefinition() when $default != null:
return $default(_that.id,_that.symbol,_that.name,_that.decimals,_that.priceUsd,_that.hasPrice,_that.contractAddress,_that.iconUrl,_that.isNative);case _:
  return null;

}
}

}

/// @nodoc


class _EvmTokenDefinition implements EvmTokenDefinition {
  const _EvmTokenDefinition({required this.id, required this.symbol, required this.name, required this.decimals, required this.priceUsd, this.hasPrice = false, this.contractAddress, this.iconUrl, this.isNative = false});
  

@override final  String id;
@override final  String symbol;
@override final  String name;
@override final  int decimals;
@override final  Decimal priceUsd;
@override@JsonKey() final  bool hasPrice;
@override final  String? contractAddress;
@override final  String? iconUrl;
@override@JsonKey() final  bool isNative;

/// Create a copy of EvmTokenDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmTokenDefinitionCopyWith<_EvmTokenDefinition> get copyWith => __$EvmTokenDefinitionCopyWithImpl<_EvmTokenDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmTokenDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.hasPrice, hasPrice) || other.hasPrice == hasPrice)&&(identical(other.contractAddress, contractAddress) || other.contractAddress == contractAddress)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.isNative, isNative) || other.isNative == isNative));
}


@override
int get hashCode => Object.hash(runtimeType,id,symbol,name,decimals,priceUsd,hasPrice,contractAddress,iconUrl,isNative);

@override
String toString() {
  return 'EvmTokenDefinition(id: $id, symbol: $symbol, name: $name, decimals: $decimals, priceUsd: $priceUsd, hasPrice: $hasPrice, contractAddress: $contractAddress, iconUrl: $iconUrl, isNative: $isNative)';
}


}

/// @nodoc
abstract mixin class _$EvmTokenDefinitionCopyWith<$Res> implements $EvmTokenDefinitionCopyWith<$Res> {
  factory _$EvmTokenDefinitionCopyWith(_EvmTokenDefinition value, $Res Function(_EvmTokenDefinition) _then) = __$EvmTokenDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String id, String symbol, String name, int decimals, Decimal priceUsd, bool hasPrice, String? contractAddress, String? iconUrl, bool isNative
});




}
/// @nodoc
class __$EvmTokenDefinitionCopyWithImpl<$Res>
    implements _$EvmTokenDefinitionCopyWith<$Res> {
  __$EvmTokenDefinitionCopyWithImpl(this._self, this._then);

  final _EvmTokenDefinition _self;
  final $Res Function(_EvmTokenDefinition) _then;

/// Create a copy of EvmTokenDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? name = null,Object? decimals = null,Object? priceUsd = null,Object? hasPrice = null,Object? contractAddress = freezed,Object? iconUrl = freezed,Object? isNative = null,}) {
  return _then(_EvmTokenDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,hasPrice: null == hasPrice ? _self.hasPrice : hasPrice // ignore: cast_nullable_to_non_nullable
as bool,contractAddress: freezed == contractAddress ? _self.contractAddress : contractAddress // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
