// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solana_token_market_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SolanaTokenInfoDto {

@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) String? get tokenAddress;@JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString) String? get tokenSymbol;@JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString) String? get tokenName;@JsonKey(fromJson: _solanaTokenMarketReadNullableInt) int? get decimals;@JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString) String? get oracleAddress;@JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? get tokenIcon;
/// Create a copy of SolanaTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaTokenInfoDtoCopyWith<SolanaTokenInfoDto> get copyWith => _$SolanaTokenInfoDtoCopyWithImpl<SolanaTokenInfoDto>(this as SolanaTokenInfoDto, _$identity);

  /// Serializes this SolanaTokenInfoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaTokenInfoDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaTokenInfoDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class $SolanaTokenInfoDtoCopyWith<$Res>  {
  factory $SolanaTokenInfoDtoCopyWith(SolanaTokenInfoDto value, $Res Function(SolanaTokenInfoDto) _then) = _$SolanaTokenInfoDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString) String? tokenName,@JsonKey(fromJson: _solanaTokenMarketReadNullableInt) int? decimals,@JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString) String? oracleAddress,@JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? tokenIcon
});




}
/// @nodoc
class _$SolanaTokenInfoDtoCopyWithImpl<$Res>
    implements $SolanaTokenInfoDtoCopyWith<$Res> {
  _$SolanaTokenInfoDtoCopyWithImpl(this._self, this._then);

  final SolanaTokenInfoDto _self;
  final $Res Function(SolanaTokenInfoDto) _then;

/// Create a copy of SolanaTokenInfoDto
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


/// Adds pattern-matching-related methods to [SolanaTokenInfoDto].
extension SolanaTokenInfoDtoPatterns on SolanaTokenInfoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaTokenInfoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaTokenInfoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaTokenInfoDto value)  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenInfoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaTokenInfoDto value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenInfoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString)  String? tokenName, @JsonKey(fromJson: _solanaTokenMarketReadNullableInt)  int? decimals, @JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString)  String? oracleAddress, @JsonKey(fromJson: _solanaTokenMarketReadNullableString)  String? tokenIcon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SolanaTokenInfoDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString)  String? tokenName, @JsonKey(fromJson: _solanaTokenMarketReadNullableInt)  int? decimals, @JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString)  String? oracleAddress, @JsonKey(fromJson: _solanaTokenMarketReadNullableString)  String? tokenIcon)  $default,) {final _that = this;
switch (_that) {
case _SolanaTokenInfoDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString)  String? tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString)  String? tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString)  String? tokenName, @JsonKey(fromJson: _solanaTokenMarketReadNullableInt)  int? decimals, @JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString)  String? oracleAddress, @JsonKey(fromJson: _solanaTokenMarketReadNullableString)  String? tokenIcon)?  $default,) {final _that = this;
switch (_that) {
case _SolanaTokenInfoDto() when $default != null:
return $default(_that.tokenAddress,_that.tokenSymbol,_that.tokenName,_that.decimals,_that.oracleAddress,_that.tokenIcon);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _SolanaTokenInfoDto extends SolanaTokenInfoDto {
  const _SolanaTokenInfoDto({@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) this.tokenAddress, @JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString) this.tokenSymbol, @JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString) this.tokenName, @JsonKey(fromJson: _solanaTokenMarketReadNullableInt) this.decimals, @JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString) this.oracleAddress, @JsonKey(fromJson: _solanaTokenMarketReadNullableString) this.tokenIcon}): super._();
  factory _SolanaTokenInfoDto.fromJson(Map<String, dynamic> json) => _$SolanaTokenInfoDtoFromJson(json);

@override@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) final  String? tokenAddress;
@override@JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString) final  String? tokenSymbol;
@override@JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString) final  String? tokenName;
@override@JsonKey(fromJson: _solanaTokenMarketReadNullableInt) final  int? decimals;
@override@JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString) final  String? oracleAddress;
@override@JsonKey(fromJson: _solanaTokenMarketReadNullableString) final  String? tokenIcon;

/// Create a copy of SolanaTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaTokenInfoDtoCopyWith<_SolanaTokenInfoDto> get copyWith => __$SolanaTokenInfoDtoCopyWithImpl<_SolanaTokenInfoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SolanaTokenInfoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaTokenInfoDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.tokenSymbol, tokenSymbol) || other.tokenSymbol == tokenSymbol)&&(identical(other.tokenName, tokenName) || other.tokenName == tokenName)&&(identical(other.decimals, decimals) || other.decimals == decimals)&&(identical(other.oracleAddress, oracleAddress) || other.oracleAddress == oracleAddress)&&(identical(other.tokenIcon, tokenIcon) || other.tokenIcon == tokenIcon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,tokenSymbol,tokenName,decimals,oracleAddress,tokenIcon);

@override
String toString() {
  return 'SolanaTokenInfoDto(tokenAddress: $tokenAddress, tokenSymbol: $tokenSymbol, tokenName: $tokenName, decimals: $decimals, oracleAddress: $oracleAddress, tokenIcon: $tokenIcon)';
}


}

/// @nodoc
abstract mixin class _$SolanaTokenInfoDtoCopyWith<$Res> implements $SolanaTokenInfoDtoCopyWith<$Res> {
  factory _$SolanaTokenInfoDtoCopyWith(_SolanaTokenInfoDto value, $Res Function(_SolanaTokenInfoDto) _then) = __$SolanaTokenInfoDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) String? tokenAddress,@JsonKey(name: 'token_symbol', fromJson: _solanaTokenMarketReadNullableString) String? tokenSymbol,@JsonKey(name: 'token_name', fromJson: _solanaTokenMarketReadNullableString) String? tokenName,@JsonKey(fromJson: _solanaTokenMarketReadNullableInt) int? decimals,@JsonKey(name: 'oracle_addr', fromJson: _solanaTokenMarketReadNullableString) String? oracleAddress,@JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? tokenIcon
});




}
/// @nodoc
class __$SolanaTokenInfoDtoCopyWithImpl<$Res>
    implements _$SolanaTokenInfoDtoCopyWith<$Res> {
  __$SolanaTokenInfoDtoCopyWithImpl(this._self, this._then);

  final _SolanaTokenInfoDto _self;
  final $Res Function(_SolanaTokenInfoDto) _then;

/// Create a copy of SolanaTokenInfoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? tokenSymbol = freezed,Object? tokenName = freezed,Object? decimals = freezed,Object? oracleAddress = freezed,Object? tokenIcon = freezed,}) {
  return _then(_SolanaTokenInfoDto(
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
mixin _$SolanaTokenInfoBatchItemDto {

@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) String? get tokenAddress; SolanaTokenInfoDto? get info;
/// Create a copy of SolanaTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaTokenInfoBatchItemDtoCopyWith<SolanaTokenInfoBatchItemDto> get copyWith => _$SolanaTokenInfoBatchItemDtoCopyWithImpl<SolanaTokenInfoBatchItemDto>(this as SolanaTokenInfoBatchItemDto, _$identity);

  /// Serializes this SolanaTokenInfoBatchItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaTokenInfoBatchItemDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,info);

@override
String toString() {
  return 'SolanaTokenInfoBatchItemDto(tokenAddress: $tokenAddress, info: $info)';
}


}

/// @nodoc
abstract mixin class $SolanaTokenInfoBatchItemDtoCopyWith<$Res>  {
  factory $SolanaTokenInfoBatchItemDtoCopyWith(SolanaTokenInfoBatchItemDto value, $Res Function(SolanaTokenInfoBatchItemDto) _then) = _$SolanaTokenInfoBatchItemDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) String? tokenAddress, SolanaTokenInfoDto? info
});


$SolanaTokenInfoDtoCopyWith<$Res>? get info;

}
/// @nodoc
class _$SolanaTokenInfoBatchItemDtoCopyWithImpl<$Res>
    implements $SolanaTokenInfoBatchItemDtoCopyWith<$Res> {
  _$SolanaTokenInfoBatchItemDtoCopyWithImpl(this._self, this._then);

  final SolanaTokenInfoBatchItemDto _self;
  final $Res Function(SolanaTokenInfoBatchItemDto) _then;

/// Create a copy of SolanaTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tokenAddress = freezed,Object? info = freezed,}) {
  return _then(_self.copyWith(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as SolanaTokenInfoDto?,
  ));
}
/// Create a copy of SolanaTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SolanaTokenInfoDtoCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $SolanaTokenInfoDtoCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// Adds pattern-matching-related methods to [SolanaTokenInfoBatchItemDto].
extension SolanaTokenInfoBatchItemDtoPatterns on SolanaTokenInfoBatchItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaTokenInfoBatchItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaTokenInfoBatchItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaTokenInfoBatchItemDto value)  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenInfoBatchItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaTokenInfoBatchItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenInfoBatchItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString)  String? tokenAddress,  SolanaTokenInfoDto? info)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SolanaTokenInfoBatchItemDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString)  String? tokenAddress,  SolanaTokenInfoDto? info)  $default,) {final _that = this;
switch (_that) {
case _SolanaTokenInfoBatchItemDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString)  String? tokenAddress,  SolanaTokenInfoDto? info)?  $default,) {final _that = this;
switch (_that) {
case _SolanaTokenInfoBatchItemDto() when $default != null:
return $default(_that.tokenAddress,_that.info);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SolanaTokenInfoBatchItemDto extends SolanaTokenInfoBatchItemDto {
  const _SolanaTokenInfoBatchItemDto({@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) this.tokenAddress, this.info}): super._();
  factory _SolanaTokenInfoBatchItemDto.fromJson(Map<String, dynamic> json) => _$SolanaTokenInfoBatchItemDtoFromJson(json);

@override@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) final  String? tokenAddress;
@override final  SolanaTokenInfoDto? info;

/// Create a copy of SolanaTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaTokenInfoBatchItemDtoCopyWith<_SolanaTokenInfoBatchItemDto> get copyWith => __$SolanaTokenInfoBatchItemDtoCopyWithImpl<_SolanaTokenInfoBatchItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SolanaTokenInfoBatchItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaTokenInfoBatchItemDto&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tokenAddress,info);

@override
String toString() {
  return 'SolanaTokenInfoBatchItemDto(tokenAddress: $tokenAddress, info: $info)';
}


}

/// @nodoc
abstract mixin class _$SolanaTokenInfoBatchItemDtoCopyWith<$Res> implements $SolanaTokenInfoBatchItemDtoCopyWith<$Res> {
  factory _$SolanaTokenInfoBatchItemDtoCopyWith(_SolanaTokenInfoBatchItemDto value, $Res Function(_SolanaTokenInfoBatchItemDto) _then) = __$SolanaTokenInfoBatchItemDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'token_address', fromJson: _solanaTokenMarketReadNullableString) String? tokenAddress, SolanaTokenInfoDto? info
});


@override $SolanaTokenInfoDtoCopyWith<$Res>? get info;

}
/// @nodoc
class __$SolanaTokenInfoBatchItemDtoCopyWithImpl<$Res>
    implements _$SolanaTokenInfoBatchItemDtoCopyWith<$Res> {
  __$SolanaTokenInfoBatchItemDtoCopyWithImpl(this._self, this._then);

  final _SolanaTokenInfoBatchItemDto _self;
  final $Res Function(_SolanaTokenInfoBatchItemDto) _then;

/// Create a copy of SolanaTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tokenAddress = freezed,Object? info = freezed,}) {
  return _then(_SolanaTokenInfoBatchItemDto(
tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as SolanaTokenInfoDto?,
  ));
}

/// Create a copy of SolanaTokenInfoBatchItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SolanaTokenInfoDtoCopyWith<$Res>? get info {
    if (_self.info == null) {
    return null;
  }

  return $SolanaTokenInfoDtoCopyWith<$Res>(_self.info!, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}


/// @nodoc
mixin _$SolanaMarketDataPointDto {

@JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? get address;@JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal) Decimal get priceUsd;
/// Create a copy of SolanaMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaMarketDataPointDtoCopyWith<SolanaMarketDataPointDto> get copyWith => _$SolanaMarketDataPointDtoCopyWithImpl<SolanaMarketDataPointDto>(this as SolanaMarketDataPointDto, _$identity);

  /// Serializes this SolanaMarketDataPointDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaMarketDataPointDto&&(identical(other.address, address) || other.address == address)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,priceUsd);

@override
String toString() {
  return 'SolanaMarketDataPointDto(address: $address, priceUsd: $priceUsd)';
}


}

/// @nodoc
abstract mixin class $SolanaMarketDataPointDtoCopyWith<$Res>  {
  factory $SolanaMarketDataPointDtoCopyWith(SolanaMarketDataPointDto value, $Res Function(SolanaMarketDataPointDto) _then) = _$SolanaMarketDataPointDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? address,@JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal) Decimal priceUsd
});




}
/// @nodoc
class _$SolanaMarketDataPointDtoCopyWithImpl<$Res>
    implements $SolanaMarketDataPointDtoCopyWith<$Res> {
  _$SolanaMarketDataPointDtoCopyWithImpl(this._self, this._then);

  final SolanaMarketDataPointDto _self;
  final $Res Function(SolanaMarketDataPointDto) _then;

/// Create a copy of SolanaMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? priceUsd = null,}) {
  return _then(_self.copyWith(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [SolanaMarketDataPointDto].
extension SolanaMarketDataPointDtoPatterns on SolanaMarketDataPointDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaMarketDataPointDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaMarketDataPointDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaMarketDataPointDto value)  $default,){
final _that = this;
switch (_that) {
case _SolanaMarketDataPointDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaMarketDataPointDto value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaMarketDataPointDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _solanaTokenMarketReadNullableString)  String? address, @JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal)  Decimal priceUsd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SolanaMarketDataPointDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _solanaTokenMarketReadNullableString)  String? address, @JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal)  Decimal priceUsd)  $default,) {final _that = this;
switch (_that) {
case _SolanaMarketDataPointDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _solanaTokenMarketReadNullableString)  String? address, @JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal)  Decimal priceUsd)?  $default,) {final _that = this;
switch (_that) {
case _SolanaMarketDataPointDto() when $default != null:
return $default(_that.address,_that.priceUsd);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SolanaMarketDataPointDto extends SolanaMarketDataPointDto {
  const _SolanaMarketDataPointDto({@JsonKey(fromJson: _solanaTokenMarketReadNullableString) this.address, @JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal) required this.priceUsd}): super._();
  factory _SolanaMarketDataPointDto.fromJson(Map<String, dynamic> json) => _$SolanaMarketDataPointDtoFromJson(json);

@override@JsonKey(fromJson: _solanaTokenMarketReadNullableString) final  String? address;
@override@JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal) final  Decimal priceUsd;

/// Create a copy of SolanaMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaMarketDataPointDtoCopyWith<_SolanaMarketDataPointDto> get copyWith => __$SolanaMarketDataPointDtoCopyWithImpl<_SolanaMarketDataPointDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SolanaMarketDataPointDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaMarketDataPointDto&&(identical(other.address, address) || other.address == address)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,priceUsd);

@override
String toString() {
  return 'SolanaMarketDataPointDto(address: $address, priceUsd: $priceUsd)';
}


}

/// @nodoc
abstract mixin class _$SolanaMarketDataPointDtoCopyWith<$Res> implements $SolanaMarketDataPointDtoCopyWith<$Res> {
  factory _$SolanaMarketDataPointDtoCopyWith(_SolanaMarketDataPointDto value, $Res Function(_SolanaMarketDataPointDto) _then) = __$SolanaMarketDataPointDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _solanaTokenMarketReadNullableString) String? address,@JsonKey(name: 'price_usd', fromJson: _solanaTokenMarketReadDecimal, toJson: _solanaTokenMarketWriteDecimal) Decimal priceUsd
});




}
/// @nodoc
class __$SolanaMarketDataPointDtoCopyWithImpl<$Res>
    implements _$SolanaMarketDataPointDtoCopyWith<$Res> {
  __$SolanaMarketDataPointDtoCopyWithImpl(this._self, this._then);

  final _SolanaMarketDataPointDto _self;
  final $Res Function(_SolanaMarketDataPointDto) _then;

/// Create a copy of SolanaMarketDataPointDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? priceUsd = null,}) {
  return _then(_SolanaMarketDataPointDto(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}

// dart format on
