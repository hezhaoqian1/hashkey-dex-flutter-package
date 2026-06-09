// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_with_signature_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginWithSignatureRequest {

 String? get address; String? get msg; String? get signature; String? get registerId; String get chain;
/// Create a copy of LoginWithSignatureRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginWithSignatureRequestCopyWith<LoginWithSignatureRequest> get copyWith => _$LoginWithSignatureRequestCopyWithImpl<LoginWithSignatureRequest>(this as LoginWithSignatureRequest, _$identity);

  /// Serializes this LoginWithSignatureRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginWithSignatureRequest&&(identical(other.address, address) || other.address == address)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.signature, signature) || other.signature == signature)&&(identical(other.registerId, registerId) || other.registerId == registerId)&&(identical(other.chain, chain) || other.chain == chain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,msg,signature,registerId,chain);

@override
String toString() {
  return 'LoginWithSignatureRequest(address: $address, msg: $msg, signature: $signature, registerId: $registerId, chain: $chain)';
}


}

/// @nodoc
abstract mixin class $LoginWithSignatureRequestCopyWith<$Res>  {
  factory $LoginWithSignatureRequestCopyWith(LoginWithSignatureRequest value, $Res Function(LoginWithSignatureRequest) _then) = _$LoginWithSignatureRequestCopyWithImpl;
@useResult
$Res call({
 String? address, String? msg, String? signature, String? registerId, String chain
});




}
/// @nodoc
class _$LoginWithSignatureRequestCopyWithImpl<$Res>
    implements $LoginWithSignatureRequestCopyWith<$Res> {
  _$LoginWithSignatureRequestCopyWithImpl(this._self, this._then);

  final LoginWithSignatureRequest _self;
  final $Res Function(LoginWithSignatureRequest) _then;

/// Create a copy of LoginWithSignatureRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? msg = freezed,Object? signature = freezed,Object? registerId = freezed,Object? chain = null,}) {
  return _then(_self.copyWith(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,signature: freezed == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String?,registerId: freezed == registerId ? _self.registerId : registerId // ignore: cast_nullable_to_non_nullable
as String?,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginWithSignatureRequest].
extension LoginWithSignatureRequestPatterns on LoginWithSignatureRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginWithSignatureRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginWithSignatureRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginWithSignatureRequest value)  $default,){
final _that = this;
switch (_that) {
case _LoginWithSignatureRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginWithSignatureRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LoginWithSignatureRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? address,  String? msg,  String? signature,  String? registerId,  String chain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginWithSignatureRequest() when $default != null:
return $default(_that.address,_that.msg,_that.signature,_that.registerId,_that.chain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? address,  String? msg,  String? signature,  String? registerId,  String chain)  $default,) {final _that = this;
switch (_that) {
case _LoginWithSignatureRequest():
return $default(_that.address,_that.msg,_that.signature,_that.registerId,_that.chain);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? address,  String? msg,  String? signature,  String? registerId,  String chain)?  $default,) {final _that = this;
switch (_that) {
case _LoginWithSignatureRequest() when $default != null:
return $default(_that.address,_that.msg,_that.signature,_that.registerId,_that.chain);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class _LoginWithSignatureRequest extends LoginWithSignatureRequest {
  const _LoginWithSignatureRequest({this.address, this.msg, this.signature, this.registerId, required this.chain}): super._();
  factory _LoginWithSignatureRequest.fromJson(Map<String, dynamic> json) => _$LoginWithSignatureRequestFromJson(json);

@override final  String? address;
@override final  String? msg;
@override final  String? signature;
@override final  String? registerId;
@override final  String chain;

/// Create a copy of LoginWithSignatureRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginWithSignatureRequestCopyWith<_LoginWithSignatureRequest> get copyWith => __$LoginWithSignatureRequestCopyWithImpl<_LoginWithSignatureRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginWithSignatureRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginWithSignatureRequest&&(identical(other.address, address) || other.address == address)&&(identical(other.msg, msg) || other.msg == msg)&&(identical(other.signature, signature) || other.signature == signature)&&(identical(other.registerId, registerId) || other.registerId == registerId)&&(identical(other.chain, chain) || other.chain == chain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,msg,signature,registerId,chain);

@override
String toString() {
  return 'LoginWithSignatureRequest(address: $address, msg: $msg, signature: $signature, registerId: $registerId, chain: $chain)';
}


}

/// @nodoc
abstract mixin class _$LoginWithSignatureRequestCopyWith<$Res> implements $LoginWithSignatureRequestCopyWith<$Res> {
  factory _$LoginWithSignatureRequestCopyWith(_LoginWithSignatureRequest value, $Res Function(_LoginWithSignatureRequest) _then) = __$LoginWithSignatureRequestCopyWithImpl;
@override @useResult
$Res call({
 String? address, String? msg, String? signature, String? registerId, String chain
});




}
/// @nodoc
class __$LoginWithSignatureRequestCopyWithImpl<$Res>
    implements _$LoginWithSignatureRequestCopyWith<$Res> {
  __$LoginWithSignatureRequestCopyWithImpl(this._self, this._then);

  final _LoginWithSignatureRequest _self;
  final $Res Function(_LoginWithSignatureRequest) _then;

/// Create a copy of LoginWithSignatureRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? msg = freezed,Object? signature = freezed,Object? registerId = freezed,Object? chain = null,}) {
  return _then(_LoginWithSignatureRequest(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,msg: freezed == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String?,signature: freezed == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String?,registerId: freezed == registerId ? _self.registerId : registerId // ignore: cast_nullable_to_non_nullable
as String?,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
