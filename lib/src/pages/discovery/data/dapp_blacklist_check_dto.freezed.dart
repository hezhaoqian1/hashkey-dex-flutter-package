// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dapp_blacklist_check_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DappBlacklistCheckDto {

@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool) bool? get isBlacklisted;@JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString) String get matchedDomain;@JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString) String get matchedName;@JsonKey(fromJson: _dappBlacklistReadString) String get reason;
/// Create a copy of DappBlacklistCheckDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DappBlacklistCheckDtoCopyWith<DappBlacklistCheckDto> get copyWith => _$DappBlacklistCheckDtoCopyWithImpl<DappBlacklistCheckDto>(this as DappBlacklistCheckDto, _$identity);

  /// Serializes this DappBlacklistCheckDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DappBlacklistCheckDto&&(identical(other.isBlacklisted, isBlacklisted) || other.isBlacklisted == isBlacklisted)&&(identical(other.matchedDomain, matchedDomain) || other.matchedDomain == matchedDomain)&&(identical(other.matchedName, matchedName) || other.matchedName == matchedName)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isBlacklisted,matchedDomain,matchedName,reason);

@override
String toString() {
  return 'DappBlacklistCheckDto(isBlacklisted: $isBlacklisted, matchedDomain: $matchedDomain, matchedName: $matchedName, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DappBlacklistCheckDtoCopyWith<$Res>  {
  factory $DappBlacklistCheckDtoCopyWith(DappBlacklistCheckDto value, $Res Function(DappBlacklistCheckDto) _then) = _$DappBlacklistCheckDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool) bool? isBlacklisted,@JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString) String matchedDomain,@JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString) String matchedName,@JsonKey(fromJson: _dappBlacklistReadString) String reason
});




}
/// @nodoc
class _$DappBlacklistCheckDtoCopyWithImpl<$Res>
    implements $DappBlacklistCheckDtoCopyWith<$Res> {
  _$DappBlacklistCheckDtoCopyWithImpl(this._self, this._then);

  final DappBlacklistCheckDto _self;
  final $Res Function(DappBlacklistCheckDto) _then;

/// Create a copy of DappBlacklistCheckDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isBlacklisted = freezed,Object? matchedDomain = null,Object? matchedName = null,Object? reason = null,}) {
  return _then(_self.copyWith(
isBlacklisted: freezed == isBlacklisted ? _self.isBlacklisted : isBlacklisted // ignore: cast_nullable_to_non_nullable
as bool?,matchedDomain: null == matchedDomain ? _self.matchedDomain : matchedDomain // ignore: cast_nullable_to_non_nullable
as String,matchedName: null == matchedName ? _self.matchedName : matchedName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DappBlacklistCheckDto].
extension DappBlacklistCheckDtoPatterns on DappBlacklistCheckDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DappBlacklistCheckDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DappBlacklistCheckDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DappBlacklistCheckDto value)  $default,){
final _that = this;
switch (_that) {
case _DappBlacklistCheckDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DappBlacklistCheckDto value)?  $default,){
final _that = this;
switch (_that) {
case _DappBlacklistCheckDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool)  bool? isBlacklisted, @JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString)  String matchedDomain, @JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString)  String matchedName, @JsonKey(fromJson: _dappBlacklistReadString)  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DappBlacklistCheckDto() when $default != null:
return $default(_that.isBlacklisted,_that.matchedDomain,_that.matchedName,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool)  bool? isBlacklisted, @JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString)  String matchedDomain, @JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString)  String matchedName, @JsonKey(fromJson: _dappBlacklistReadString)  String reason)  $default,) {final _that = this;
switch (_that) {
case _DappBlacklistCheckDto():
return $default(_that.isBlacklisted,_that.matchedDomain,_that.matchedName,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool)  bool? isBlacklisted, @JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString)  String matchedDomain, @JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString)  String matchedName, @JsonKey(fromJson: _dappBlacklistReadString)  String reason)?  $default,) {final _that = this;
switch (_that) {
case _DappBlacklistCheckDto() when $default != null:
return $default(_that.isBlacklisted,_that.matchedDomain,_that.matchedName,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DappBlacklistCheckDto implements DappBlacklistCheckDto {
  const _DappBlacklistCheckDto({@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool) this.isBlacklisted, @JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString) this.matchedDomain = '', @JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString) this.matchedName = '', @JsonKey(fromJson: _dappBlacklistReadString) this.reason = ''});
  factory _DappBlacklistCheckDto.fromJson(Map<String, dynamic> json) => _$DappBlacklistCheckDtoFromJson(json);

@override@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool) final  bool? isBlacklisted;
@override@JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString) final  String matchedDomain;
@override@JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString) final  String matchedName;
@override@JsonKey(fromJson: _dappBlacklistReadString) final  String reason;

/// Create a copy of DappBlacklistCheckDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DappBlacklistCheckDtoCopyWith<_DappBlacklistCheckDto> get copyWith => __$DappBlacklistCheckDtoCopyWithImpl<_DappBlacklistCheckDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DappBlacklistCheckDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DappBlacklistCheckDto&&(identical(other.isBlacklisted, isBlacklisted) || other.isBlacklisted == isBlacklisted)&&(identical(other.matchedDomain, matchedDomain) || other.matchedDomain == matchedDomain)&&(identical(other.matchedName, matchedName) || other.matchedName == matchedName)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isBlacklisted,matchedDomain,matchedName,reason);

@override
String toString() {
  return 'DappBlacklistCheckDto(isBlacklisted: $isBlacklisted, matchedDomain: $matchedDomain, matchedName: $matchedName, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$DappBlacklistCheckDtoCopyWith<$Res> implements $DappBlacklistCheckDtoCopyWith<$Res> {
  factory _$DappBlacklistCheckDtoCopyWith(_DappBlacklistCheckDto value, $Res Function(_DappBlacklistCheckDto) _then) = __$DappBlacklistCheckDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool) bool? isBlacklisted,@JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString) String matchedDomain,@JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString) String matchedName,@JsonKey(fromJson: _dappBlacklistReadString) String reason
});




}
/// @nodoc
class __$DappBlacklistCheckDtoCopyWithImpl<$Res>
    implements _$DappBlacklistCheckDtoCopyWith<$Res> {
  __$DappBlacklistCheckDtoCopyWithImpl(this._self, this._then);

  final _DappBlacklistCheckDto _self;
  final $Res Function(_DappBlacklistCheckDto) _then;

/// Create a copy of DappBlacklistCheckDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isBlacklisted = freezed,Object? matchedDomain = null,Object? matchedName = null,Object? reason = null,}) {
  return _then(_DappBlacklistCheckDto(
isBlacklisted: freezed == isBlacklisted ? _self.isBlacklisted : isBlacklisted // ignore: cast_nullable_to_non_nullable
as bool?,matchedDomain: null == matchedDomain ? _self.matchedDomain : matchedDomain // ignore: cast_nullable_to_non_nullable
as String,matchedName: null == matchedName ? _self.matchedName : matchedName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
