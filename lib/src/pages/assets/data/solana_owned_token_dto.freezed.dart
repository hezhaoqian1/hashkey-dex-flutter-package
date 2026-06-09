// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solana_owned_token_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SolanaOwnedTokenDto {

@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString) String? get tokenAddress;@JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString) String? get tokenSymbol;@JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString) String? get tokenName;@JsonKey(fromJson: _solanaOwnedTokenReadNullableInt) int? get decimals;@JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal) Decimal get amount;@JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool) bool get isNative;@JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString) String? get oracleAddress;@JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString) String? get tokenIcon;
/// Create a copy of SolanaOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaOwnedTokenDtoCopyWith<SolanaOwnedTokenDto> get copyWith => _$SolanaOwnedTokenDtoCopyWithImpl<SolanaOwnedTokenDto>(this as SolanaOwnedTokenDto, _$identity);

  /// Serializes this SolanaOwnedTokenDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaOwnedTokenDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,amount,isNative,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaOwnedTokenDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class $SolanaOwnedTokenDtoCopyWith<$Res>  {
  factory $SolanaOwnedTokenDtoCopyWith(SolanaOwnedTokenDto value, $Res Function(SolanaOwnedTokenDto) _then) = _$SolanaOwnedTokenDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString) String? tokenName,@JsonKey(fromJson: _solanaOwnedTokenReadNullableInt) int? decimals,@JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal) Decimal amount,@JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool) bool isNative,@JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString) String? oracleAddress,@JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString) String? tokenIcon
});




}
/// @nodoc
class _$SolanaOwnedTokenDtoCopyWithImpl<$Res>
    implements $SolanaOwnedTokenDtoCopyWith<$Res> {
  _$SolanaOwnedTokenDtoCopyWithImpl(this._self, this._then);

  final SolanaOwnedTokenDto _self;
  final $Res Function(SolanaOwnedTokenDto) _then;

/// Create a copy of SolanaOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenSymbol: freezed == tokenSymbol ? _self.tokenSymbol : tokenSymbol // ignore: cast_nullable_to_non_nullable
as String?,tokenName: freezed == tokenName ? _self.tokenName : tokenName // ignore: cast_nullable_to_non_nullable
as String?,decimals: freezed == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SolanaOwnedTokenDto].
extension SolanaOwnedTokenDtoPatterns on SolanaOwnedTokenDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaOwnedTokenDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaOwnedTokenDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaOwnedTokenDto value)  $default,){
final _that = this;
switch (_that) {
case _SolanaOwnedTokenDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaOwnedTokenDto value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaOwnedTokenDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenName, @JsonKey(fromJson: _solanaOwnedTokenReadNullableInt)  int? decimals, @JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal)  Decimal amount, @JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool)  bool isNative, @JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString)  String? oracleAddress, @JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SolanaOwnedTokenDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenName, @JsonKey(fromJson: _solanaOwnedTokenReadNullableInt)  int? decimals, @JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal)  Decimal amount, @JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool)  bool isNative, @JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString)  String? oracleAddress, @JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenIcon)  $default,) {final _that = this;
switch (_that) {
case _SolanaOwnedTokenDto():
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenName, @JsonKey(fromJson: _solanaOwnedTokenReadNullableInt)  int? decimals, @JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal)  Decimal amount, @JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool)  bool isNative, @JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString)  String? oracleAddress, @JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString)  String? tokenIcon)?  $default,) {final _that = this;
switch (_that) {
case _SolanaOwnedTokenDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.amount,_that.isNative,_that.oracleAddress,_that.tokenIcon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SolanaOwnedTokenDto extends SolanaOwnedTokenDto {
  const _SolanaOwnedTokenDto({@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString) this.tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString) this.tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString) this.tokenName, @JsonKey(fromJson: _solanaOwnedTokenReadNullableInt) this.decimals, @JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal) required this.amount, @JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool) this.isNative = false, @JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString) this.oracleAddress, @JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString) this.tokenIcon}): super._();
  factory _SolanaOwnedTokenDto.fromJson(Map<String, dynamic> json) => _$SolanaOwnedTokenDtoFromJson(json);

@override@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString) final  String? tokenAddress;
@override@JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString) final  String? tokenSymbol;
@override@JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString) final  String? tokenName;
@override@JsonKey(fromJson: _solanaOwnedTokenReadNullableInt) final  int? decimals;
@override@JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal) final  Decimal amount;
@override@JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool) final  bool isNative;
@override@JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString) final  String? oracleAddress;
@override@JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString) final  String? tokenIcon;

/// Create a copy of SolanaOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaOwnedTokenDtoCopyWith<_SolanaOwnedTokenDto> get copyWith => __$SolanaOwnedTokenDtoCopyWithImpl<_SolanaOwnedTokenDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SolanaOwnedTokenDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaOwnedTokenDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,amount,isNative,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaOwnedTokenDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, amount: $amount, isNative: $isNative, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class _$SolanaOwnedTokenDtoCopyWith<$Res> implements $SolanaOwnedTokenDtoCopyWith<$Res> {
  factory _$SolanaOwnedTokenDtoCopyWith(_SolanaOwnedTokenDto value, $Res Function(_SolanaOwnedTokenDto) _then) = __$SolanaOwnedTokenDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _solanaOwnedTokenReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _solanaOwnedTokenReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _solanaOwnedTokenReadNullableString) String? tokenName,@JsonKey(fromJson: _solanaOwnedTokenReadNullableInt) int? decimals,@JsonKey(fromJson: _solanaOwnedTokenReadDecimal, toJson: _solanaOwnedTokenWriteDecimal) Decimal amount,@JsonKey(name: 'is_native', fromJson: _solanaOwnedTokenReadBool) bool isNative,@JsonKey(name: 'oracle_addr', fromJson: _solanaOwnedTokenReadNullableString) String? oracleAddress,@JsonKey(name: 'token_icon', fromJson: _solanaOwnedTokenReadNullableString) String? tokenIcon
});




}
/// @nodoc
class __$SolanaOwnedTokenDtoCopyWithImpl<$Res>
    implements _$SolanaOwnedTokenDtoCopyWith<$Res> {
  __$SolanaOwnedTokenDtoCopyWithImpl(this._self, this._then);

  final _SolanaOwnedTokenDto _self;
  final $Res Function(_SolanaOwnedTokenDto) _then;

/// Create a copy of SolanaOwnedTokenDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? amount = null,Object? isNative = null,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_SolanaOwnedTokenDto(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenSymbol: freezed == tokenSymbol ? _self.tokenSymbol : tokenSymbol // ignore: cast_nullable_to_non_nullable
as String?,tokenName: freezed == tokenName ? _self.tokenName : tokenName // ignore: cast_nullable_to_non_nullable
as String?,decimals: freezed == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
