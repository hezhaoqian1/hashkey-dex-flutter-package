// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solana_tokens_by_owner_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SolanaOwnedToken {

 String? get tokenAddress; String get symbol; String get name; int get decimals; Decimal get amount; bool get isNative; String? get oracleAddress; String? get tokenIcon;
/// Create a copy of SolanaOwnedToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaOwnedTokenCopyWith<SolanaOwnedToken> get copyWith => _$SolanaOwnedTokenCopyWithImpl<SolanaOwnedToken>(this as SolanaOwnedToken, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaOwnedToken&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,amount,isNative,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaOwnedToken(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class $SolanaOwnedTokenCopyWith<$Res>  {
  factory $SolanaOwnedTokenCopyWith(SolanaOwnedToken value, $Res Function(SolanaOwnedToken) _then) = _$SolanaOwnedTokenCopyWithImpl;
@useResult
$Res call({
 String? tokenAddress, String symbol, String name, int decimals, Decimal amount, bool isNative, String? oracleAddress, String? tokenIcon
});




}
/// @nodoc
class _$SolanaOwnedTokenCopyWithImpl<$Res>
    implements $SolanaOwnedTokenCopyWith<$Res> {
  _$SolanaOwnedTokenCopyWithImpl(this._self, this._then);

  final SolanaOwnedToken _self;
  final $Res Function(SolanaOwnedToken) _then;

/// Create a copy of SolanaOwnedToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? symbol = null,Object? name = null,Object? decimals = null,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SolanaOwnedToken].
extension SolanaOwnedTokenPatterns on SolanaOwnedToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaOwnedToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaOwnedToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaOwnedToken value)  $default,){
final _that = this;
switch (_that) {
case _SolanaOwnedToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaOwnedToken value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaOwnedToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? tokenAddress,  String symbol,  String name,  int decimals,  Decimal amount,  bool isNative,  String? oracleAddress,  String? tokenIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SolanaOwnedToken() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? tokenAddress,  String symbol,  String name,  int decimals,  Decimal amount,  bool isNative,  String? oracleAddress,  String? tokenIcon)  $default,) {final _that = this;
switch (_that) {
case _SolanaOwnedToken():
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? tokenAddress,  String symbol,  String name,  int decimals,  Decimal amount,  bool isNative,  String? oracleAddress,  String? tokenIcon)?  $default,) {final _that = this;
switch (_that) {
case _SolanaOwnedToken() when $default != null:
return $default(_that.tokenAddress,_that.symbol,_that.name,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon);case _:
  return null;

}
}

}

/// @nodoc


class _SolanaOwnedToken implements SolanaOwnedToken {
  const _SolanaOwnedToken({required this.tokenAddress, required this.symbol, required this.name, required this.decimals, required this.amount, required this.isNative, this.oracleAddress, this.tokenIcon});
  

@override final  String? tokenAddress;
@override final  String symbol;
@override final  String name;
@override final  int decimals;
@override final  Decimal amount;
@override final  bool isNative;
@override final  String? oracleAddress;
@override final  String? tokenIcon;

/// Create a copy of SolanaOwnedToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaOwnedTokenCopyWith<_SolanaOwnedToken> get copyWith => __$SolanaOwnedTokenCopyWithImpl<_SolanaOwnedToken>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaOwnedToken&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}


@override
int get hashCode => Object.hash(runtimeType,tokenAddress,symbol,name,decimals,amount,isNative,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaOwnedToken(tokenAddress: $tokenAddress, symbol: $symbol, name: $name, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class _$SolanaOwnedTokenCopyWith<$Res> implements $SolanaOwnedTokenCopyWith<$Res> {
  factory _$SolanaOwnedTokenCopyWith(_SolanaOwnedToken value, $Res Function(_SolanaOwnedToken) _then) = __$SolanaOwnedTokenCopyWithImpl;
@override @useResult
$Res call({
 String? tokenAddress, String symbol, String name, int decimals, Decimal amount, bool isNative, String? oracleAddress, String? tokenIcon
});




}
/// @nodoc
class __$SolanaOwnedTokenCopyWithImpl<$Res>
    implements _$SolanaOwnedTokenCopyWith<$Res> {
  __$SolanaOwnedTokenCopyWithImpl(this._self, this._then);

  final _SolanaOwnedToken _self;
  final $Res Function(_SolanaOwnedToken) _then;

/// Create a copy of SolanaOwnedToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? symbol = null,Object? name = null,Object? decimals = null,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_SolanaOwnedToken(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
