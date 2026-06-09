// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_session_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DexAuthSession {

 String get accessToken; String get refreshToken; String? get walletId; String? get address; int? get expiresIn;
/// Create a copy of DexAuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexAuthSessionCopyWith<DexAuthSession> get copyWith => _$DexAuthSessionCopyWithImpl<DexAuthSession>(this as DexAuthSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexAuthSession&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.walletId, walletId) || other.walletId == walletId)&&(identical(other.address, address) || other.address == address)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,walletId,address,expiresIn);

@override
String toString() {
  return 'DexAuthSession(accessToken: $accessToken, refreshToken: $refreshToken, walletId: $walletId, address: $address, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class $DexAuthSessionCopyWith<$Res>  {
  factory $DexAuthSessionCopyWith(DexAuthSession value, $Res Function(DexAuthSession) _then) = _$DexAuthSessionCopyWithImpl;
@useResult
$Res call({
 String accessToken, String refreshToken, String? walletId, String? address, int? expiresIn
});




}
/// @nodoc
class _$DexAuthSessionCopyWithImpl<$Res>
    implements $DexAuthSessionCopyWith<$Res> {
  _$DexAuthSessionCopyWithImpl(this._self, this._then);

  final DexAuthSession _self;
  final $Res Function(DexAuthSession) _then;

/// Create a copy of DexAuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? refreshToken = null,Object? walletId = freezed,Object? address = freezed,Object? expiresIn = freezed,}) {
  return _then(_self.copyWith(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DexAuthSession].
extension DexAuthSessionPatterns on DexAuthSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexAuthSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexAuthSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexAuthSession value)  $default,){
final _that = this;
switch (_that) {
case _DexAuthSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexAuthSession value)?  $default,){
final _that = this;
switch (_that) {
case _DexAuthSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String refreshToken,  String? walletId,  String? address,  int? expiresIn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexAuthSession() when $default != null:
return $default(_that.accessToken,_that.refreshToken,_that.walletId,_that.address,_that.expiresIn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String refreshToken,  String? walletId,  String? address,  int? expiresIn)  $default,) {final _that = this;
switch (_that) {
case _DexAuthSession():
return $default(_that.accessToken,_that.refreshToken,_that.walletId,_that.address,_that.expiresIn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String refreshToken,  String? walletId,  String? address,  int? expiresIn)?  $default,) {final _that = this;
switch (_that) {
case _DexAuthSession() when $default != null:
return $default(_that.accessToken,_that.refreshToken,_that.walletId,_that.address,_that.expiresIn);case _:
  return null;

}
}

}

/// @nodoc


class _DexAuthSession extends DexAuthSession {
  const _DexAuthSession({required this.accessToken, required this.refreshToken, this.walletId, this.address, this.expiresIn}): super._();
  

@override final  String accessToken;
@override final  String refreshToken;
@override final  String? walletId;
@override final  String? address;
@override final  int? expiresIn;

/// Create a copy of DexAuthSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexAuthSessionCopyWith<_DexAuthSession> get copyWith => __$DexAuthSessionCopyWithImpl<_DexAuthSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexAuthSession&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.walletId, walletId) || other.walletId == walletId)&&(identical(other.address, address) || other.address == address)&&(identical(other.expiresIn, expiresIn) || other.expiresIn == expiresIn));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,walletId,address,expiresIn);

@override
String toString() {
  return 'DexAuthSession(accessToken: $accessToken, refreshToken: $refreshToken, walletId: $walletId, address: $address, expiresIn: $expiresIn)';
}


}

/// @nodoc
abstract mixin class _$DexAuthSessionCopyWith<$Res> implements $DexAuthSessionCopyWith<$Res> {
  factory _$DexAuthSessionCopyWith(_DexAuthSession value, $Res Function(_DexAuthSession) _then) = __$DexAuthSessionCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String refreshToken, String? walletId, String? address, int? expiresIn
});




}
/// @nodoc
class __$DexAuthSessionCopyWithImpl<$Res>
    implements _$DexAuthSessionCopyWith<$Res> {
  __$DexAuthSessionCopyWithImpl(this._self, this._then);

  final _DexAuthSession _self;
  final $Res Function(_DexAuthSession) _then;

/// Create a copy of DexAuthSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? refreshToken = null,Object? walletId = freezed,Object? address = freezed,Object? expiresIn = freezed,}) {
  return _then(_DexAuthSession(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,walletId: freezed == walletId ? _self.walletId : walletId // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,expiresIn: freezed == expiresIn ? _self.expiresIn : expiresIn // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
