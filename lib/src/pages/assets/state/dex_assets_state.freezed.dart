// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dex_assets_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DexAssetsState {

 DexAssetsStatus get status; List<DexAsset> get assets; String? get message;
/// Create a copy of DexAssetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexAssetsStateCopyWith<DexAssetsState> get copyWith => _$DexAssetsStateCopyWithImpl<DexAssetsState>(this as DexAssetsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexAssetsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.assets, assets)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(assets),message);

@override
String toString() {
  return 'DexAssetsState(status: $status, assets: $assets, message: $message)';
}


}

/// @nodoc
abstract mixin class $DexAssetsStateCopyWith<$Res>  {
  factory $DexAssetsStateCopyWith(DexAssetsState value, $Res Function(DexAssetsState) _then) = _$DexAssetsStateCopyWithImpl;
@useResult
$Res call({
 DexAssetsStatus status, List<DexAsset> assets, String? message
});




}
/// @nodoc
class _$DexAssetsStateCopyWithImpl<$Res>
    implements $DexAssetsStateCopyWith<$Res> {
  _$DexAssetsStateCopyWithImpl(this._self, this._then);

  final DexAssetsState _self;
  final $Res Function(DexAssetsState) _then;

/// Create a copy of DexAssetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? assets = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DexAssetsStatus,assets: null == assets ? _self.assets : assets // ignore: cast_nullable_to_non_nullable
as List<DexAsset>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DexAssetsState].
extension DexAssetsStatePatterns on DexAssetsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexAssetsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexAssetsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexAssetsState value)  $default,){
final _that = this;
switch (_that) {
case _DexAssetsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexAssetsState value)?  $default,){
final _that = this;
switch (_that) {
case _DexAssetsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DexAssetsStatus status,  List<DexAsset> assets,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexAssetsState() when $default != null:
return $default(_that.status,_that.assets,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DexAssetsStatus status,  List<DexAsset> assets,  String? message)  $default,) {final _that = this;
switch (_that) {
case _DexAssetsState():
return $default(_that.status,_that.assets,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DexAssetsStatus status,  List<DexAsset> assets,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _DexAssetsState() when $default != null:
return $default(_that.status,_that.assets,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _DexAssetsState extends DexAssetsState {
  const _DexAssetsState({required this.status, final  List<DexAsset> assets = const <DexAsset>[], this.message}): _assets = assets,super._();
  

@override final  DexAssetsStatus status;
 final  List<DexAsset> _assets;
@override@JsonKey() List<DexAsset> get assets {
  if (_assets is EqualUnmodifiableListView) return _assets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assets);
}

@override final  String? message;

/// Create a copy of DexAssetsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexAssetsStateCopyWith<_DexAssetsState> get copyWith => __$DexAssetsStateCopyWithImpl<_DexAssetsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexAssetsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._assets, _assets)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_assets),message);

@override
String toString() {
  return 'DexAssetsState(status: $status, assets: $assets, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DexAssetsStateCopyWith<$Res> implements $DexAssetsStateCopyWith<$Res> {
  factory _$DexAssetsStateCopyWith(_DexAssetsState value, $Res Function(_DexAssetsState) _then) = __$DexAssetsStateCopyWithImpl;
@override @useResult
$Res call({
 DexAssetsStatus status, List<DexAsset> assets, String? message
});




}
/// @nodoc
class __$DexAssetsStateCopyWithImpl<$Res>
    implements _$DexAssetsStateCopyWith<$Res> {
  __$DexAssetsStateCopyWithImpl(this._self, this._then);

  final _DexAssetsState _self;
  final $Res Function(_DexAssetsState) _then;

/// Create a copy of DexAssetsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? assets = null,Object? message = freezed,}) {
  return _then(_DexAssetsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DexAssetsStatus,assets: null == assets ? _self._assets : assets // ignore: cast_nullable_to_non_nullable
as List<DexAsset>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
