// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_chain.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EvmChainConfig {

 String get key; String get displayName; int get chainId; String get rpcUrl; String get nativeSymbol;
/// Create a copy of EvmChainConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmChainConfigCopyWith<EvmChainConfig> get copyWith => _$EvmChainConfigCopyWithImpl<EvmChainConfig>(this as EvmChainConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmChainConfig&&(identical(other.key, key) || other.key == key)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.rpcUrl, rpcUrl) || other.rpcUrl == rpcUrl)&&(identical(other.nativeSymbol, nativeSymbol) || other.nativeSymbol == nativeSymbol));
}


@override
int get hashCode => Object.hash(runtimeType,key,displayName,chainId,rpcUrl,nativeSymbol);

@override
String toString() {
  return 'EvmChainConfig(key: $key, displayName: $displayName, chainId: $chainId, rpcUrl: $rpcUrl, nativeSymbol: $nativeSymbol)';
}


}

/// @nodoc
abstract mixin class $EvmChainConfigCopyWith<$Res>  {
  factory $EvmChainConfigCopyWith(EvmChainConfig value, $Res Function(EvmChainConfig) _then) = _$EvmChainConfigCopyWithImpl;
@useResult
$Res call({
 String key, String displayName, int chainId, String rpcUrl, String nativeSymbol
});




}
/// @nodoc
class _$EvmChainConfigCopyWithImpl<$Res>
    implements $EvmChainConfigCopyWith<$Res> {
  _$EvmChainConfigCopyWithImpl(this._self, this._then);

  final EvmChainConfig _self;
  final $Res Function(EvmChainConfig) _then;

/// Create a copy of EvmChainConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? displayName = null,Object? chainId = null,Object? rpcUrl = null,Object? nativeSymbol = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as int,rpcUrl: null == rpcUrl ? _self.rpcUrl : rpcUrl // ignore: cast_nullable_to_non_nullable
as String,nativeSymbol: null == nativeSymbol ? _self.nativeSymbol : nativeSymbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmChainConfig].
extension EvmChainConfigPatterns on EvmChainConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmChainConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmChainConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmChainConfig value)  $default,){
final _that = this;
switch (_that) {
case _EvmChainConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmChainConfig value)?  $default,){
final _that = this;
switch (_that) {
case _EvmChainConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String displayName,  int chainId,  String rpcUrl,  String nativeSymbol)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmChainConfig() when $default != null:
return $default(_that.key,_that.displayName,_that.chainId,_that.rpcUrl,_that.nativeSymbol);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String displayName,  int chainId,  String rpcUrl,  String nativeSymbol)  $default,) {final _that = this;
switch (_that) {
case _EvmChainConfig():
return $default(_that.key,_that.displayName,_that.chainId,_that.rpcUrl,_that.nativeSymbol);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String displayName,  int chainId,  String rpcUrl,  String nativeSymbol)?  $default,) {final _that = this;
switch (_that) {
case _EvmChainConfig() when $default != null:
return $default(_that.key,_that.displayName,_that.chainId,_that.rpcUrl,_that.nativeSymbol);case _:
  return null;

}
}

}

/// @nodoc


class _EvmChainConfig implements EvmChainConfig {
  const _EvmChainConfig({required this.key, required this.displayName, required this.chainId, required this.rpcUrl, required this.nativeSymbol});
  

@override final  String key;
@override final  String displayName;
@override final  int chainId;
@override final  String rpcUrl;
@override final  String nativeSymbol;

/// Create a copy of EvmChainConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmChainConfigCopyWith<_EvmChainConfig> get copyWith => __$EvmChainConfigCopyWithImpl<_EvmChainConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmChainConfig&&(identical(other.key, key) || other.key == key)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.rpcUrl, rpcUrl) || other.rpcUrl == rpcUrl)&&(identical(other.nativeSymbol, nativeSymbol) || other.nativeSymbol == nativeSymbol));
}


@override
int get hashCode => Object.hash(runtimeType,key,displayName,chainId,rpcUrl,nativeSymbol);

@override
String toString() {
  return 'EvmChainConfig(key: $key, displayName: $displayName, chainId: $chainId, rpcUrl: $rpcUrl, nativeSymbol: $nativeSymbol)';
}


}

/// @nodoc
abstract mixin class _$EvmChainConfigCopyWith<$Res> implements $EvmChainConfigCopyWith<$Res> {
  factory _$EvmChainConfigCopyWith(_EvmChainConfig value, $Res Function(_EvmChainConfig) _then) = __$EvmChainConfigCopyWithImpl;
@override @useResult
$Res call({
 String key, String displayName, int chainId, String rpcUrl, String nativeSymbol
});




}
/// @nodoc
class __$EvmChainConfigCopyWithImpl<$Res>
    implements _$EvmChainConfigCopyWith<$Res> {
  __$EvmChainConfigCopyWithImpl(this._self, this._then);

  final _EvmChainConfig _self;
  final $Res Function(_EvmChainConfig) _then;

/// Create a copy of EvmChainConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? displayName = null,Object? chainId = null,Object? rpcUrl = null,Object? nativeSymbol = null,}) {
  return _then(_EvmChainConfig(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as int,rpcUrl: null == rpcUrl ? _self.rpcUrl : rpcUrl // ignore: cast_nullable_to_non_nullable
as String,nativeSymbol: null == nativeSymbol ? _self.nativeSymbol : nativeSymbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
