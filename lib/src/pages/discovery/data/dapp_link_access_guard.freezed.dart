// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dapp_link_access_guard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DexDappLinkAccessDecision {

 bool get isBlacklisted; String get matchedDomain; String get matchedName; String get reason;
/// Create a copy of DexDappLinkAccessDecision
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexDappLinkAccessDecisionCopyWith<DexDappLinkAccessDecision> get copyWith => _$DexDappLinkAccessDecisionCopyWithImpl<DexDappLinkAccessDecision>(this as DexDappLinkAccessDecision, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexDappLinkAccessDecision&&(identical(other.isBlacklisted, isBlacklisted) || other.isBlacklisted == isBlacklisted)&&(identical(other.matchedDomain, matchedDomain) || other.matchedDomain == matchedDomain)&&(identical(other.matchedName, matchedName) || other.matchedName == matchedName)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,isBlacklisted,matchedDomain,matchedName,reason);

@override
String toString() {
  return 'DexDappLinkAccessDecision(isBlacklisted: $isBlacklisted, matchedDomain: $matchedDomain, matchedName: $matchedName, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DexDappLinkAccessDecisionCopyWith<$Res>  {
  factory $DexDappLinkAccessDecisionCopyWith(DexDappLinkAccessDecision value, $Res Function(DexDappLinkAccessDecision) _then) = _$DexDappLinkAccessDecisionCopyWithImpl;
@useResult
$Res call({
 bool isBlacklisted, String matchedDomain, String matchedName, String reason
});




}
/// @nodoc
class _$DexDappLinkAccessDecisionCopyWithImpl<$Res>
    implements $DexDappLinkAccessDecisionCopyWith<$Res> {
  _$DexDappLinkAccessDecisionCopyWithImpl(this._self, this._then);

  final DexDappLinkAccessDecision _self;
  final $Res Function(DexDappLinkAccessDecision) _then;

/// Create a copy of DexDappLinkAccessDecision
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isBlacklisted = null,Object? matchedDomain = null,Object? matchedName = null,Object? reason = null,}) {
  return _then(_self.copyWith(
isBlacklisted: null == isBlacklisted ? _self.isBlacklisted : isBlacklisted // ignore: cast_nullable_to_non_nullable
as bool,matchedDomain: null == matchedDomain ? _self.matchedDomain : matchedDomain // ignore: cast_nullable_to_non_nullable
as String,matchedName: null == matchedName ? _self.matchedName : matchedName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DexDappLinkAccessDecision].
extension DexDappLinkAccessDecisionPatterns on DexDappLinkAccessDecision {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexDappLinkAccessDecision value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexDappLinkAccessDecision() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexDappLinkAccessDecision value)  $default,){
final _that = this;
switch (_that) {
case _DexDappLinkAccessDecision():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexDappLinkAccessDecision value)?  $default,){
final _that = this;
switch (_that) {
case _DexDappLinkAccessDecision() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isBlacklisted,  String matchedDomain,  String matchedName,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexDappLinkAccessDecision() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isBlacklisted,  String matchedDomain,  String matchedName,  String reason)  $default,) {final _that = this;
switch (_that) {
case _DexDappLinkAccessDecision():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isBlacklisted,  String matchedDomain,  String matchedName,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _DexDappLinkAccessDecision() when $default != null:
return $default(_that.isBlacklisted,_that.matchedDomain,_that.matchedName,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _DexDappLinkAccessDecision extends DexDappLinkAccessDecision {
  const _DexDappLinkAccessDecision({required this.isBlacklisted, this.matchedDomain = '', this.matchedName = '', this.reason = ''}): super._();
  

@override final  bool isBlacklisted;
@override@JsonKey() final  String matchedDomain;
@override@JsonKey() final  String matchedName;
@override@JsonKey() final  String reason;

/// Create a copy of DexDappLinkAccessDecision
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexDappLinkAccessDecisionCopyWith<_DexDappLinkAccessDecision> get copyWith => __$DexDappLinkAccessDecisionCopyWithImpl<_DexDappLinkAccessDecision>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexDappLinkAccessDecision&&(identical(other.isBlacklisted, isBlacklisted) || other.isBlacklisted == isBlacklisted)&&(identical(other.matchedDomain, matchedDomain) || other.matchedDomain == matchedDomain)&&(identical(other.matchedName, matchedName) || other.matchedName == matchedName)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,isBlacklisted,matchedDomain,matchedName,reason);

@override
String toString() {
  return 'DexDappLinkAccessDecision(isBlacklisted: $isBlacklisted, matchedDomain: $matchedDomain, matchedName: $matchedName, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$DexDappLinkAccessDecisionCopyWith<$Res> implements $DexDappLinkAccessDecisionCopyWith<$Res> {
  factory _$DexDappLinkAccessDecisionCopyWith(_DexDappLinkAccessDecision value, $Res Function(_DexDappLinkAccessDecision) _then) = __$DexDappLinkAccessDecisionCopyWithImpl;
@override @useResult
$Res call({
 bool isBlacklisted, String matchedDomain, String matchedName, String reason
});




}
/// @nodoc
class __$DexDappLinkAccessDecisionCopyWithImpl<$Res>
    implements _$DexDappLinkAccessDecisionCopyWith<$Res> {
  __$DexDappLinkAccessDecisionCopyWithImpl(this._self, this._then);

  final _DexDappLinkAccessDecision _self;
  final $Res Function(_DexDappLinkAccessDecision) _then;

/// Create a copy of DexDappLinkAccessDecision
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isBlacklisted = null,Object? matchedDomain = null,Object? matchedName = null,Object? reason = null,}) {
  return _then(_DexDappLinkAccessDecision(
isBlacklisted: null == isBlacklisted ? _self.isBlacklisted : isBlacklisted // ignore: cast_nullable_to_non_nullable
as bool,matchedDomain: null == matchedDomain ? _self.matchedDomain : matchedDomain // ignore: cast_nullable_to_non_nullable
as String,matchedName: null == matchedName ? _self.matchedName : matchedName // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
