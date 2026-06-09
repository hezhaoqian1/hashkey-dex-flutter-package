// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solana_token_market_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SolanaTokenInfo {

 String get tokenAddress; String get symbol; String get name; int get decimals; String? get oracleAddress; String? get tokenIcon;
/// Create a copy of SolanaTokenInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaTokenInfoCopyWith<SolanaTokenInfo> get copyWith => _$SolanaTokenInfoCopyWithImpl<SolanaTokenInfo>(this as SolanaTokenInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaTokenInfo&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaTokenInfo(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class $SolanaTokenInfoCopyWith<$Res>  {
  factory $SolanaTokenInfoCopyWith(SolanaTokenInfo value, $Res Function(SolanaTokenInfo) _then) = _$SolanaTokenInfoCopyWithImpl;
@useResult
$Res call({
 String tokenAddress, String symbol, String name, int decimals, String? oracleAddress, String? tokenIcon
});




}
/// @nodoc
class _$SolanaTokenInfoCopyWithImpl<$Res>
    implements $SolanaTokenInfoCopyWith<$Res> {
  _$SolanaTokenInfoCopyWithImpl(this._self, this._then);

  final SolanaTokenInfo _self;
  final $Res Function(SolanaTokenInfo) _then;

/// Create a copy of SolanaTokenInfo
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


/// Adds pattern-matching-related methods to [SolanaTokenInfo].
extension SolanaTokenInfoPatterns on SolanaTokenInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaTokenInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaTokenInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaTokenInfo value)  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaTokenInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenInfo() when $default != null:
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
case _SolanaTokenInfo() when $default != null:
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
case _SolanaTokenInfo():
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
case _SolanaTokenInfo() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
  return null;

}
}

}

/// @nodoc


class _SolanaTokenInfo implements SolanaTokenInfo {
  const _SolanaTokenInfo({required this.tokenAddress, required this.symbol, required this.name, required this.decimals, this.oracleAddress, this.tokenIcon});
  

@override final  String tokenAddress;
@override final  String symbol;
@override final  String name;
@override final  int decimals;
@override final  String? oracleAddress;
@override final  String? tokenIcon;

/// Create a copy of SolanaTokenInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaTokenInfoCopyWith<_SolanaTokenInfo> get copyWith => __$SolanaTokenInfoCopyWithImpl<_SolanaTokenInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaTokenInfo&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaTokenInfo(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class _$SolanaTokenInfoCopyWith<$Res> implements $SolanaTokenInfoCopyWith<$Res> {
  factory _$SolanaTokenInfoCopyWith(_SolanaTokenInfo value, $Res Function(_SolanaTokenInfo) _then) = __$SolanaTokenInfoCopyWithImpl;
@override @useResult
$Res call({
 String tokenAddress, String symbol, String name, int decimals, String? oracleAddress, String? tokenIcon
});




}
/// @nodoc
class __$SolanaTokenInfoCopyWithImpl<$Res>
    implements _$SolanaTokenInfoCopyWith<$Res> {
  __$SolanaTokenInfoCopyWithImpl(this._self, this._then);

  final _SolanaTokenInfo _self;
  final $Res Function(_SolanaTokenInfo) _then;

/// Create a copy of SolanaTokenInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = null,Object? symbol = null,Object? name = null,Object? decimals = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_SolanaTokenInfo(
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
