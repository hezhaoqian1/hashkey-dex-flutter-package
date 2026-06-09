// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_token_info_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EvmTokenInfo {

 String get tokenAddress; String get symbol; String get name; int get decimals; String? get oracleAddress; String? get tokenIcon;
/// Create a copy of EvmTokenInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmTokenInfoCopyWith<EvmTokenInfo> get copyWith => _$EvmTokenInfoCopyWithImpl<EvmTokenInfo>(this as EvmTokenInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmTokenInfo&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'EvmTokenInfo(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class $EvmTokenInfoCopyWith<$Res>  {
  factory $EvmTokenInfoCopyWith(EvmTokenInfo value, $Res Function(EvmTokenInfo) _then) = _$EvmTokenInfoCopyWithImpl;
@useResult
$Res call({
 String tokenAddress, String symbol, String name, int decimals, String? oracleAddress, String? tokenIcon
});




}
/// @nodoc
class _$EvmTokenInfoCopyWithImpl<$Res>
    implements $EvmTokenInfoCopyWith<$Res> {
  _$EvmTokenInfoCopyWithImpl(this._self, this._then);

  final EvmTokenInfo _self;
  final $Res Function(EvmTokenInfo) _then;

/// Create a copy of EvmTokenInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = null,Object? symbol = null,Object? name = null,Object? decimals = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: null == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmTokenInfo].
extension EvmTokenInfoPatterns on EvmTokenInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmTokenInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmTokenInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmTokenInfo value)  $default,){
final _that = this;
switch (_that) {
case _EvmTokenInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmTokenInfo value)?  $default,){
final _that = this;
switch (_that) {
case _EvmTokenInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tokenAddress,  String symbol,  String name,  int decimals,  String? oracleAddress,  String? tokenIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmTokenInfo() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tokenAddress,  String symbol,  String name,  int decimals,  String? oracleAddress,  String? tokenIcon)  $default,) {final _that = this;
switch (_that) {
case _EvmTokenInfo():
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tokenAddress,  String symbol,  String name,  int decimals,  String? oracleAddress,  String? tokenIcon)?  $default,) {final _that = this;
switch (_that) {
case _EvmTokenInfo() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
  return null;

}
}

}

/// @nodoc


class _EvmTokenInfo implements EvmTokenInfo {
  const _EvmTokenInfo({required this.tokenAddress, required this.symbol, required this.name, required this.decimals, this.oracleAddress, this.tokenIcon});
  

@override final  String tokenAddress;
@override final  String symbol;
@override final  String name;
@override final  int decimals;
@override final  String? oracleAddress;
@override final  String? tokenIcon;

/// Create a copy of EvmTokenInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmTokenInfoCopyWith<_EvmTokenInfo> get copyWith => __$EvmTokenInfoCopyWithImpl<_EvmTokenInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmTokenInfo&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'EvmTokenInfo(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class _$EvmTokenInfoCopyWith<$Res> implements $EvmTokenInfoCopyWith<$Res> {
  factory _$EvmTokenInfoCopyWith(_EvmTokenInfo value, $Res Function(_EvmTokenInfo) _then) = __$EvmTokenInfoCopyWithImpl;
@override @useResult
$Res call({
 String tokenAddress, String symbol, String name, int decimals, String? oracleAddress, String? tokenIcon
});




}
/// @nodoc
class __$EvmTokenInfoCopyWithImpl<$Res>
    implements _$EvmTokenInfoCopyWith<$Res> {
  __$EvmTokenInfoCopyWithImpl(this._self, this._then);

  final _EvmTokenInfo _self;
  final $Res Function(_EvmTokenInfo) _then;

/// Create a copy of EvmTokenInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = null,Object? symbol = null,Object? name = null,Object? decimals = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_EvmTokenInfo(
tokenAddress: null == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
