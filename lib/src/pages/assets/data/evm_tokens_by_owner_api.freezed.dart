// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_tokens_by_owner_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EvmOwnedToken {

 String? get tokenAddress; String get symbol; String get name; int get decimals; Decimal get amount; bool get isNative; String? get oracleAddress; String? get tokenIcon; Decimal? get priceUsd; Decimal? get valueUsd; String? get source;
/// Create a copy of EvmOwnedToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmOwnedTokenCopyWith<EvmOwnedToken> get copyWith => _$EvmOwnedTokenCopyWithImpl<EvmOwnedToken>(this as EvmOwnedToken, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmOwnedToken&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.valueUsd, valueUsd) || other.valueUsd == valueUsd)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,amount,isNative,oracleAddress,tokenIcon,priceUsd,valueUsd,source);

@override
String toString() {
  return 'EvmOwnedToken(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon, priceUsd: $priceUsd, valueUsd: $valueUsd, source: $source)';
}


}

/// @nodoc
abstract mixin class $EvmOwnedTokenCopyWith<$Res>  {
  factory $EvmOwnedTokenCopyWith(EvmOwnedToken value, $Res Function(EvmOwnedToken) _then) = _$EvmOwnedTokenCopyWithImpl;
@useResult
$Res call({
 String? tokenAddress, String symbol, String name, int decimals, Decimal amount, bool isNative, String? oracleAddress, String? tokenIcon, Decimal? priceUsd, Decimal? valueUsd, String? source
});




}
/// @nodoc
class _$EvmOwnedTokenCopyWithImpl<$Res>
    implements $EvmOwnedTokenCopyWith<$Res> {
  _$EvmOwnedTokenCopyWithImpl(this._self, this._then);

  final EvmOwnedToken _self;
  final $Res Function(EvmOwnedToken) _then;

/// Create a copy of EvmOwnedToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? symbol = null,Object? name = null,Object? decimals = null,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,Object? priceUsd = freezed,Object? valueUsd = freezed,Object? source = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,priceUsd: freezed == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal?,valueUsd: freezed == valueUsd ? _self.valueUsd : valueUsd // ignore: cast_nullable_to_non_nullable
as Decimal?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmOwnedToken].
extension EvmOwnedTokenPatterns on EvmOwnedToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmOwnedToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmOwnedToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmOwnedToken value)  $default,){
final _that = this;
switch (_that) {
case _EvmOwnedToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmOwnedToken value)?  $default,){
final _that = this;
switch (_that) {
case _EvmOwnedToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? tokenAddress,  String symbol,  String name,  int decimals,  Decimal amount,  bool isNative,  String? oracleAddress,  String? tokenIcon,  Decimal? priceUsd,  Decimal? valueUsd,  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmOwnedToken() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon,_that.priceUsd,_that.valueUsd,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? tokenAddress,  String symbol,  String name,  int decimals,  Decimal amount,  bool isNative,  String? oracleAddress,  String? tokenIcon,  Decimal? priceUsd,  Decimal? valueUsd,  String? source)  $default,) {final _that = this;
switch (_that) {
case _EvmOwnedToken():
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon,_that.priceUsd,_that.valueUsd,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? tokenAddress,  String symbol,  String name,  int decimals,  Decimal amount,  bool isNative,  String? oracleAddress,  String? tokenIcon,  Decimal? priceUsd,  Decimal? valueUsd,  String? source)?  $default,) {final _that = this;
switch (_that) {
case _EvmOwnedToken() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon,_that.priceUsd,_that.valueUsd,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _EvmOwnedToken implements EvmOwnedToken {
  const _EvmOwnedToken({required this.tokenAddress, required this.symbol, required this.name, required this.decimals, required this.amount, required this.isNative, this.oracleAddress, this.tokenIcon, this.priceUsd, this.valueUsd, this.source});


@override final  String? tokenAddress;
@override final  String symbol;
@override final  String name;
@override final  int decimals;
@override final  Decimal amount;
@override final  bool isNative;
@override final  String? oracleAddress;
@override final  String? tokenIcon;
@override final  Decimal? priceUsd;
@override final  Decimal? valueUsd;
@override final  String? source;

/// Create a copy of EvmOwnedToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmOwnedTokenCopyWith<_EvmOwnedToken> get copyWith => __$EvmOwnedTokenCopyWithImpl<_EvmOwnedToken>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmOwnedToken&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.valueUsd, valueUsd) || other.valueUsd == valueUsd)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,amount,isNative,oracleAddress,tokenIcon,priceUsd,valueUsd,source);

@override
String toString() {
  return 'EvmOwnedToken(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon, priceUsd: $priceUsd, valueUsd: $valueUsd, source: $source)';
}


}

/// @nodoc
abstract mixin class _$EvmOwnedTokenCopyWith<$Res> implements $EvmOwnedTokenCopyWith<$Res> {
  factory _$EvmOwnedTokenCopyWith(_EvmOwnedToken value, $Res Function(_EvmOwnedToken) _then) = __$EvmOwnedTokenCopyWithImpl;
@override @useResult
$Res call({
 String? tokenAddress, String symbol, String name, int decimals, Decimal amount, bool isNative, String? oracleAddress, String? tokenIcon, Decimal? priceUsd, Decimal? valueUsd, String? source
});




}
/// @nodoc
class __$EvmOwnedTokenCopyWithImpl<$Res>
    implements _$EvmOwnedTokenCopyWith<$Res> {
  __$EvmOwnedTokenCopyWithImpl(this._self, this._then);

  final _EvmOwnedToken _self;
  final $Res Function(_EvmOwnedToken) _then;

/// Create a copy of EvmOwnedToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? symbol = null,Object? name = null,Object? decimals = null,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,Object? priceUsd = freezed,Object? valueUsd = freezed,Object? source = freezed,}) {
  return _then(_EvmOwnedToken(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,priceUsd: freezed == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal?,valueUsd: freezed == valueUsd ? _self.valueUsd : valueUsd // ignore: cast_nullable_to_non_nullable
as Decimal?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
