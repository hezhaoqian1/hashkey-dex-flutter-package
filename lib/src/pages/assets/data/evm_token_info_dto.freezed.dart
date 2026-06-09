// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_token_info_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EvmTokenInfoDto {

@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) String? get tokenAddress;@JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString) String? get tokenSymbol;@JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString) String? get tokenName;@JsonKey(fromJson: _evmTokenInfoReadNullableInt) int? get decimals;@JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString) String? get oracleAddress;@JsonKey(fromJson: _evmTokenInfoReadNullableString) String? get tokenIcon;
/// Create a copy of EvmTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmTokenInfoDtoCopyWith<EvmTokenInfoDto> get copyWith => _$EvmTokenInfoDtoCopyWithImpl<EvmTokenInfoDto>(this as EvmTokenInfoDto, _$identity);

  /// Serializes this EvmTokenInfoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmTokenInfoDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'EvmTokenInfoDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class $EvmTokenInfoDtoCopyWith<$Res>  {
  factory $EvmTokenInfoDtoCopyWith(EvmTokenInfoDto value, $Res Function(EvmTokenInfoDto) _then) = _$EvmTokenInfoDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString) String? tokenName,@JsonKey(fromJson: _evmTokenInfoReadNullableInt) int? decimals,@JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString) String? oracleAddress,@JsonKey(fromJson: _evmTokenInfoReadNullableString) String? tokenIcon
});




}
/// @nodoc
class _$EvmTokenInfoDtoCopyWithImpl<$Res>
    implements $EvmTokenInfoDtoCopyWith<$Res> {
  _$EvmTokenInfoDtoCopyWithImpl(this._self, this._then);

  final EvmTokenInfoDto _self;
  final $Res Function(EvmTokenInfoDto) _then;

/// Create a copy of EvmTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenSymbol: freezed == tokenSymbol ? _self.tokenSymbol : tokenSymbol // ignore: cast_nullable_to_non_nullable
as String?,tokenName: freezed == tokenName ? _self.tokenName : tokenName // ignore: cast_nullable_to_non_nullable
as String?,decimals: freezed == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int?,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmTokenInfoDto].
extension EvmTokenInfoDtoPatterns on EvmTokenInfoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmTokenInfoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmTokenInfoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmTokenInfoDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmTokenInfoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmTokenInfoDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmTokenInfoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString)  String? tokenName, @JsonKey(fromJson: _evmTokenInfoReadNullableInt)  int? decimals, @JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString)  String? oracleAddress, @JsonKey(fromJson: _evmTokenInfoReadNullableString)  String? tokenIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmTokenInfoDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString)  String? tokenName, @JsonKey(fromJson: _evmTokenInfoReadNullableInt)  int? decimals, @JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString)  String? oracleAddress, @JsonKey(fromJson: _evmTokenInfoReadNullableString)  String? tokenIcon)  $default,) {final _that = this;
switch (_that) {
case _EvmTokenInfoDto():
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString)  String? tokenName, @JsonKey(fromJson: _evmTokenInfoReadNullableInt)  int? decimals, @JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString)  String? oracleAddress, @JsonKey(fromJson: _evmTokenInfoReadNullableString)  String? tokenIcon)?  $default,) {final _that = this;
switch (_that) {
case _EvmTokenInfoDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _EvmTokenInfoDto extends EvmTokenInfoDto {
  const _EvmTokenInfoDto({@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) this.tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString) this.tokenSymbol, @JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString) this.tokenName, @JsonKey(fromJson: _evmTokenInfoReadNullableInt) this.decimals, @JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString) this.oracleAddress, @JsonKey(fromJson: _evmTokenInfoReadNullableString) this.tokenIcon}): super._();
  factory _EvmTokenInfoDto.fromJson(Map<String, dynamic> json) => _$EvmTokenInfoDtoFromJson(json);

@override@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) final  String? tokenAddress;
@override@JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString) final  String? tokenSymbol;
@override@JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString) final  String? tokenName;
@override@JsonKey(fromJson: _evmTokenInfoReadNullableInt) final  int? decimals;
@override@JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString) final  String? oracleAddress;
@override@JsonKey(fromJson: _evmTokenInfoReadNullableString) final  String? tokenIcon;

/// Create a copy of EvmTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmTokenInfoDtoCopyWith<_EvmTokenInfoDto> get copyWith => __$EvmTokenInfoDtoCopyWithImpl<_EvmTokenInfoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmTokenInfoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmTokenInfoDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'EvmTokenInfoDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class _$EvmTokenInfoDtoCopyWith<$Res> implements $EvmTokenInfoDtoCopyWith<$Res> {
  factory _$EvmTokenInfoDtoCopyWith(_EvmTokenInfoDto value, $Res Function(_EvmTokenInfoDto) _then) = __$EvmTokenInfoDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _evmTokenInfoReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _evmTokenInfoReadNullableString) String? tokenName,@JsonKey(fromJson: _evmTokenInfoReadNullableInt) int? decimals,@JsonKey(name: 'oracle_addr', fromJson: _evmTokenInfoReadNullableString) String? oracleAddress,@JsonKey(fromJson: _evmTokenInfoReadNullableString) String? tokenIcon
});




}
/// @nodoc
class __$EvmTokenInfoDtoCopyWithImpl<$Res>
    implements _$EvmTokenInfoDtoCopyWith<$Res> {
  __$EvmTokenInfoDtoCopyWithImpl(this._self, this._then);

  final _EvmTokenInfoDto _self;
  final $Res Function(_EvmTokenInfoDto) _then;

/// Create a copy of EvmTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_EvmTokenInfoDto(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenSymbol: freezed == tokenSymbol ? _self.tokenSymbol : tokenSymbol // ignore: cast_nullable_to_non_nullable
as String?,tokenName: freezed == tokenName ? _self.tokenName : tokenName // ignore: cast_nullable_to_non_nullable
as String?,decimals: freezed == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int?,oracleAddress: freezed == oracleAddress ? _self.oracleAddress : oracleAddress // ignore: cast_nullable_to_non_nullable
as String?,tokenIcon: freezed == tokenIcon ? _self.tokenIcon : tokenIcon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EvmTokenInfoBatchItemDto {

@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) String? get tokenAddress; EvmTokenInfoDto? get info;
/// Create a copy of EvmTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmTokenInfoBatchItemDtoCopyWith<EvmTokenInfoBatchItemDto> get copyWith => _$EvmTokenInfoBatchItemDtoCopyWithImpl<EvmTokenInfoBatchItemDto>(this as EvmTokenInfoBatchItemDto, _$identity);

  /// Serializes this EvmTokenInfoBatchItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmTokenInfoBatchItemDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,info);

@override
String toString() {
  return 'EvmTokenInfoBatchItemDto(tokenAddress: $tokenAddress, info: $info)';
}


}

/// @nodoc
abstract mixin class $EvmTokenInfoBatchItemDtoCopyWith<$Res>  {
  factory $EvmTokenInfoBatchItemDtoCopyWith(EvmTokenInfoBatchItemDto value, $Res Function(EvmTokenInfoBatchItemDto) _then) = _$EvmTokenInfoBatchItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) String? tokenAddress, EvmTokenInfoDto? info
});


$EvmTokenInfoDtoCopyWith<$Res>? get info;

}
/// @nodoc
class _$EvmTokenInfoBatchItemDtoCopyWithImpl<$Res>
    implements $EvmTokenInfoBatchItemDtoCopyWith<$Res> {
  _$EvmTokenInfoBatchItemDtoCopyWithImpl(this._self, this._then);

  final EvmTokenInfoBatchItemDto _self;
  final $Res Function(EvmTokenInfoBatchItemDto) _then;

/// Create a copy of EvmTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? info = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as EvmTokenInfoDto?,
  ));
}
/// Create a copy of EvmTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmTokenInfoDtoCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $EvmTokenInfoDtoCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvmTokenInfoBatchItemDto].
extension EvmTokenInfoBatchItemDtoPatterns on EvmTokenInfoBatchItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmTokenInfoBatchItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmTokenInfoBatchItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmTokenInfoBatchItemDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmTokenInfoBatchItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmTokenInfoBatchItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmTokenInfoBatchItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)  String? tokenAddress,  EvmTokenInfoDto? info)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmTokenInfoBatchItemDto() when $default != null:
return $default(_that.tokenAddress,_that.info);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)  String? tokenAddress,  EvmTokenInfoDto? info)  $default,) {final _that = this;
switch (_that) {
case _EvmTokenInfoBatchItemDto():
return $default(_that.tokenAddress,_that.info);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString)  String? tokenAddress,  EvmTokenInfoDto? info)?  $default,) {final _that = this;
switch (_that) {
case _EvmTokenInfoBatchItemDto() when $default != null:
return $default(_that.tokenAddress,_that.info);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmTokenInfoBatchItemDto extends EvmTokenInfoBatchItemDto {
  const _EvmTokenInfoBatchItemDto({@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) this.tokenAddress, this.info}): super._();
  factory _EvmTokenInfoBatchItemDto.fromJson(Map<String, dynamic> json) => _$EvmTokenInfoBatchItemDtoFromJson(json);

@override@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) final  String? tokenAddress;
@override final  EvmTokenInfoDto? info;

/// Create a copy of EvmTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmTokenInfoBatchItemDtoCopyWith<_EvmTokenInfoBatchItemDto> get copyWith => __$EvmTokenInfoBatchItemDtoCopyWithImpl<_EvmTokenInfoBatchItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmTokenInfoBatchItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmTokenInfoBatchItemDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,info);

@override
String toString() {
  return 'EvmTokenInfoBatchItemDto(tokenAddress: $tokenAddress, info: $info)';
}


}

/// @nodoc
abstract mixin class _$EvmTokenInfoBatchItemDtoCopyWith<$Res> implements $EvmTokenInfoBatchItemDtoCopyWith<$Res> {
  factory _$EvmTokenInfoBatchItemDtoCopyWith(_EvmTokenInfoBatchItemDto value, $Res Function(_EvmTokenInfoBatchItemDto) _then) = __$EvmTokenInfoBatchItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _evmTokenInfoReadNullableString) String? tokenAddress, EvmTokenInfoDto? info
});


@override $EvmTokenInfoDtoCopyWith<$Res>? get info;

}
/// @nodoc
class __$EvmTokenInfoBatchItemDtoCopyWithImpl<$Res>
    implements _$EvmTokenInfoBatchItemDtoCopyWith<$Res> {
  __$EvmTokenInfoBatchItemDtoCopyWithImpl(this._self, this._then);

  final _EvmTokenInfoBatchItemDto _self;
  final $Res Function(_EvmTokenInfoBatchItemDto) _then;

/// Create a copy of EvmTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? info = freezed,}) {
  return _then(_EvmTokenInfoBatchItemDto(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as EvmTokenInfoDto?,
  ));
}

/// Create a copy of EvmTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmTokenInfoDtoCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $EvmTokenInfoDtoCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// @nodoc
mixin _$EvmMarketDataPointDto {

@JsonKey(fromJson: _evmTokenInfoReadNullableString) String? get address;@JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal) Decimal get priceUsd;
/// Create a copy of EvmMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmMarketDataPointDtoCopyWith<EvmMarketDataPointDto> get copyWith => _$EvmMarketDataPointDtoCopyWithImpl<EvmMarketDataPointDto>(this as EvmMarketDataPointDto, _$identity);

  /// Serializes this EvmMarketDataPointDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmMarketDataPointDto&&(identical(other.address, address) || other.address == address)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,priceUsd);

@override
String toString() {
  return 'EvmMarketDataPointDto(address: $address, priceUsd: $priceUsd)';
}


}

/// @nodoc
abstract mixin class $EvmMarketDataPointDtoCopyWith<$Res>  {
  factory $EvmMarketDataPointDtoCopyWith(EvmMarketDataPointDto value, $Res Function(EvmMarketDataPointDto) _then) = _$EvmMarketDataPointDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _evmTokenInfoReadNullableString) String? address,@JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal) Decimal priceUsd
});




}
/// @nodoc
class _$EvmMarketDataPointDtoCopyWithImpl<$Res>
    implements $EvmMarketDataPointDtoCopyWith<$Res> {
  _$EvmMarketDataPointDtoCopyWithImpl(this._self, this._then);

  final EvmMarketDataPointDto _self;
  final $Res Function(EvmMarketDataPointDto) _then;

/// Create a copy of EvmMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? priceUsd = null,}) {
  return _then(_self.copyWith(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmMarketDataPointDto].
extension EvmMarketDataPointDtoPatterns on EvmMarketDataPointDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmMarketDataPointDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmMarketDataPointDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmMarketDataPointDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmMarketDataPointDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmMarketDataPointDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmMarketDataPointDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _evmTokenInfoReadNullableString)  String? address, @JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal)  Decimal priceUsd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmMarketDataPointDto() when $default != null:
return $default(_that.address,_that.priceUsd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _evmTokenInfoReadNullableString)  String? address, @JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal)  Decimal priceUsd)  $default,) {final _that = this;
switch (_that) {
case _EvmMarketDataPointDto():
return $default(_that.address,_that.priceUsd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _evmTokenInfoReadNullableString)  String? address, @JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal)  Decimal priceUsd)?  $default,) {final _that = this;
switch (_that) {
case _EvmMarketDataPointDto() when $default != null:
return $default(_that.address,_that.priceUsd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmMarketDataPointDto extends EvmMarketDataPointDto {
  const _EvmMarketDataPointDto({@JsonKey(fromJson: _evmTokenInfoReadNullableString) this.address, @JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal) required this.priceUsd}): super._();
  factory _EvmMarketDataPointDto.fromJson(Map<String, dynamic> json) => _$EvmMarketDataPointDtoFromJson(json);

@override@JsonKey(fromJson: _evmTokenInfoReadNullableString) final  String? address;
@override@JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal) final  Decimal priceUsd;

/// Create a copy of EvmMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmMarketDataPointDtoCopyWith<_EvmMarketDataPointDto> get copyWith => __$EvmMarketDataPointDtoCopyWithImpl<_EvmMarketDataPointDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmMarketDataPointDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmMarketDataPointDto&&(identical(other.address, address) || other.address == address)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,priceUsd);

@override
String toString() {
  return 'EvmMarketDataPointDto(address: $address, priceUsd: $priceUsd)';
}


}

/// @nodoc
abstract mixin class _$EvmMarketDataPointDtoCopyWith<$Res> implements $EvmMarketDataPointDtoCopyWith<$Res> {
  factory _$EvmMarketDataPointDtoCopyWith(_EvmMarketDataPointDto value, $Res Function(_EvmMarketDataPointDto) _then) = __$EvmMarketDataPointDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _evmTokenInfoReadNullableString) String? address,@JsonKey(name: 'price_usd', fromJson: _evmTokenInfoReadDecimal) Decimal priceUsd
});




}
/// @nodoc
class __$EvmMarketDataPointDtoCopyWithImpl<$Res>
    implements _$EvmMarketDataPointDtoCopyWith<$Res> {
  __$EvmMarketDataPointDtoCopyWithImpl(this._self, this._then);

  final _EvmMarketDataPointDto _self;
  final $Res Function(_EvmMarketDataPointDto) _then;

/// Create a copy of EvmMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? priceUsd = null,}) {
  return _then(_EvmMarketDataPointDto(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}

// dart format on
