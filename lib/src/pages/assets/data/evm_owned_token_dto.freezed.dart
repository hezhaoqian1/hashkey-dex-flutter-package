// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_owned_token_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EvmOwnedTokenDto {

@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString) String? get tokenAddress;@JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString) String? get tokenSymbol;@JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString) String? get tokenName;@JsonKey(fromJson: _evmOwnedTokenReadNullableInt) int? get decimals;@JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal) Decimal get amount;@JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool) bool get isNative;@JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString) String? get oracleAddress;@JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString) String? get tokenIcon;@JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) Decimal? get priceUsd;@JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) Decimal? get valueUsd;@JsonKey(fromJson: _evmOwnedTokenReadNullableString) String? get source;
/// Create a copy of EvmOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmOwnedTokenDtoCopyWith<EvmOwnedTokenDto> get copyWith => _$EvmOwnedTokenDtoCopyWithImpl<EvmOwnedTokenDto>(this as EvmOwnedTokenDto, _$identity);

  /// Serializes this EvmOwnedTokenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmOwnedTokenDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.valueUsd, valueUsd) || other.valueUsd == valueUsd)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,amount,isNative,oracleAddress,tokenIcon,priceUsd,valueUsd,source);

@override
String toString() {
  return 'EvmOwnedTokenDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon, priceUsd: $priceUsd, valueUsd: $valueUsd, source: $source)';
}


}

/// @nodoc
abstract mixin class $EvmOwnedTokenDtoCopyWith<$Res>  {
  factory $EvmOwnedTokenDtoCopyWith(EvmOwnedTokenDto value, $Res Function(EvmOwnedTokenDto) _then) = _$EvmOwnedTokenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString) String? tokenName,@JsonKey(fromJson: _evmOwnedTokenReadNullableInt) int? decimals,@JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal) Decimal amount,@JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool) bool isNative,@JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString) String? oracleAddress,@JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString) String? tokenIcon,@JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) Decimal? priceUsd,@JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) Decimal? valueUsd,@JsonKey(fromJson: _evmOwnedTokenReadNullableString) String? source
});




}
/// @nodoc
class _$EvmOwnedTokenDtoCopyWithImpl<$Res>
    implements $EvmOwnedTokenDtoCopyWith<$Res> {
  _$EvmOwnedTokenDtoCopyWithImpl(this._self, this._then);

  final EvmOwnedTokenDto _self;
  final $Res Function(EvmOwnedTokenDto) _then;

/// Create a copy of EvmOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,Object? priceUsd = freezed,Object? valueUsd = freezed,Object? source = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenSymbol: freezed == tokenSymbol ? _self.tokenSymbol : tokenSymbol // ignore: cast_nullable_to_non_nullable
as String?,tokenName: freezed == tokenName ? _self.tokenName : tokenName // ignore: cast_nullable_to_non_nullable
as String?,decimals: freezed == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [EvmOwnedTokenDto].
extension EvmOwnedTokenDtoPatterns on EvmOwnedTokenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmOwnedTokenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmOwnedTokenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmOwnedTokenDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmOwnedTokenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmOwnedTokenDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmOwnedTokenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString)  String? tokenName, @JsonKey(fromJson: _evmOwnedTokenReadNullableInt)  int? decimals, @JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal)  Decimal amount, @JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool)  bool isNative, @JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString)  String? oracleAddress, @JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString)  String? tokenIcon, @JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal)  Decimal? priceUsd, @JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal)  Decimal? valueUsd, @JsonKey(fromJson: _evmOwnedTokenReadNullableString)  String? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmOwnedTokenDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon,_that.priceUsd,_that.valueUsd,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString)  String? tokenName, @JsonKey(fromJson: _evmOwnedTokenReadNullableInt)  int? decimals, @JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal)  Decimal amount, @JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool)  bool isNative, @JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString)  String? oracleAddress, @JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString)  String? tokenIcon, @JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal)  Decimal? priceUsd, @JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal)  Decimal? valueUsd, @JsonKey(fromJson: _evmOwnedTokenReadNullableString)  String? source)  $default,) {final _that = this;
switch (_that) {
case _EvmOwnedTokenDto():
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon,_that.priceUsd,_that.valueUsd,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString)  String? tokenName, @JsonKey(fromJson: _evmOwnedTokenReadNullableInt)  int? decimals, @JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal)  Decimal amount, @JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool)  bool isNative, @JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString)  String? oracleAddress, @JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString)  String? tokenIcon, @JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal)  Decimal? priceUsd, @JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal)  Decimal? valueUsd, @JsonKey(fromJson: _evmOwnedTokenReadNullableString)  String? source)?  $default,) {final _that = this;
switch (_that) {
case _EvmOwnedTokenDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon,_that.priceUsd,_that.valueUsd,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmOwnedTokenDto extends EvmOwnedTokenDto {
  const _EvmOwnedTokenDto({@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString) this.tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString) this.tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString) this.tokenName, @JsonKey(fromJson: _evmOwnedTokenReadNullableInt) this.decimals, @JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal) required this.amount, @JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool) this.isNative = false, @JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString) this.oracleAddress, @JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString) this.tokenIcon, @JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) this.priceUsd, @JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) this.valueUsd, @JsonKey(fromJson: _evmOwnedTokenReadNullableString) this.source}): super._();
  factory _EvmOwnedTokenDto.fromJson(Map<String, dynamic> json) => _$EvmOwnedTokenDtoFromJson(json);

@override@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString) final  String? tokenAddress;
@override@JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString) final  String? tokenSymbol;
@override@JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString) final  String? tokenName;
@override@JsonKey(fromJson: _evmOwnedTokenReadNullableInt) final  int? decimals;
@override@JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal) final  Decimal amount;
@override@JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool) final  bool isNative;
@override@JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString) final  String? oracleAddress;
@override@JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString) final  String? tokenIcon;
@override@JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) final  Decimal? priceUsd;
@override@JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) final  Decimal? valueUsd;
@override@JsonKey(fromJson: _evmOwnedTokenReadNullableString) final  String? source;

/// Create a copy of EvmOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmOwnedTokenDtoCopyWith<_EvmOwnedTokenDto> get copyWith => __$EvmOwnedTokenDtoCopyWithImpl<_EvmOwnedTokenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmOwnedTokenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmOwnedTokenDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.valueUsd, valueUsd) || other.valueUsd == valueUsd)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,amount,isNative,oracleAddress,tokenIcon,priceUsd,valueUsd,source);

@override
String toString() {
  return 'EvmOwnedTokenDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon, priceUsd: $priceUsd, valueUsd: $valueUsd, source: $source)';
}


}

/// @nodoc
abstract mixin class _$EvmOwnedTokenDtoCopyWith<$Res> implements $EvmOwnedTokenDtoCopyWith<$Res> {
  factory _$EvmOwnedTokenDtoCopyWith(_EvmOwnedTokenDto value, $Res Function(_EvmOwnedTokenDto) _then) = __$EvmOwnedTokenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _evmOwnedTokenReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _evmOwnedTokenReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _evmOwnedTokenReadNullableString) String? tokenName,@JsonKey(fromJson: _evmOwnedTokenReadNullableInt) int? decimals,@JsonKey(fromJson: _evmOwnedTokenReadDecimal, toJson: _evmOwnedTokenWriteDecimal) Decimal amount,@JsonKey(name: 'is_native', fromJson: _evmOwnedTokenReadBool) bool isNative,@JsonKey(name: 'oracle_addr', fromJson: _evmOwnedTokenReadNullableString) String? oracleAddress,@JsonKey(name: 'token_icon', fromJson: _evmOwnedTokenReadNullableString) String? tokenIcon,@JsonKey(name: 'price_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) Decimal? priceUsd,@JsonKey(name: 'value_usd', fromJson: _evmOwnedTokenReadNullableDecimal, toJson: _evmOwnedTokenWriteNullableDecimal) Decimal? valueUsd,@JsonKey(fromJson: _evmOwnedTokenReadNullableString) String? source
});




}
/// @nodoc
class __$EvmOwnedTokenDtoCopyWithImpl<$Res>
    implements _$EvmOwnedTokenDtoCopyWith<$Res> {
  __$EvmOwnedTokenDtoCopyWithImpl(this._self, this._then);

  final _EvmOwnedTokenDto _self;
  final $Res Function(_EvmOwnedTokenDto) _then;

/// Create a copy of EvmOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,Object? priceUsd = freezed,Object? valueUsd = freezed,Object? source = freezed,}) {
  return _then(_EvmOwnedTokenDto(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenSymbol: freezed == tokenSymbol ? _self.tokenSymbol : tokenSymbol // ignore: cast_nullable_to_non_nullable
as String?,tokenName: freezed == tokenName ? _self.tokenName : tokenName // ignore: cast_nullable_to_non_nullable
as String?,decimals: freezed == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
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
