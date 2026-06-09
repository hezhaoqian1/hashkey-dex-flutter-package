// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dapp_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DexDappSearchState {

 DexDappSearchStatus get status; String get query; List<DexDapp> get dapps; List<DexDapp> get filteredDapps; String? get message;
/// Create a copy of DexDappSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexDappSearchStateCopyWith<DexDappSearchState> get copyWith => _$DexDappSearchStateCopyWithImpl<DexDappSearchState>(this as DexDappSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexDappSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.dapps, dapps)&&const DeepCollectionEquality().equals(other.filteredDapps, filteredDapps)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,const DeepCollectionEquality().hash(dapps),const DeepCollectionEquality().hash(filteredDapps),message);

@override
String toString() {
  return 'DexDappSearchState(status: $status, query: $query, dapps: $dapps, filteredDapps: $filteredDapps, message: $message)';
}


}

/// @nodoc
abstract mixin class $DexDappSearchStateCopyWith<$Res>  {
  factory $DexDappSearchStateCopyWith(DexDappSearchState value, $Res Function(DexDappSearchState) _then) = _$DexDappSearchStateCopyWithImpl;
@useResult
$Res call({
 DexDappSearchStatus status, String query, List<DexDapp> dapps, List<DexDapp> filteredDapps, String? message
});




}
/// @nodoc
class _$DexDappSearchStateCopyWithImpl<$Res>
    implements $DexDappSearchStateCopyWith<$Res> {
  _$DexDappSearchStateCopyWithImpl(this._self, this._then);

  final DexDappSearchState _self;
  final $Res Function(DexDappSearchState) _then;

/// Create a copy of DexDappSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,Object? dapps = null,Object? filteredDapps = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DexDappSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,dapps: null == dapps ? _self.dapps : dapps // ignore: cast_nullable_to_non_nullable
as List<DexDapp>,filteredDapps: null == filteredDapps ? _self.filteredDapps : filteredDapps // ignore: cast_nullable_to_non_nullable
as List<DexDapp>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DexDappSearchState].
extension DexDappSearchStatePatterns on DexDappSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexDappSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexDappSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexDappSearchState value)  $default,){
final _that = this;
switch (_that) {
case _DexDappSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexDappSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _DexDappSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DexDappSearchStatus status,  String query,  List<DexDapp> dapps,  List<DexDapp> filteredDapps,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexDappSearchState() when $default != null:
return $default(_that.status,_that.query,_that.dapps,_that.filteredDapps,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DexDappSearchStatus status,  String query,  List<DexDapp> dapps,  List<DexDapp> filteredDapps,  String? message)  $default,) {final _that = this;
switch (_that) {
case _DexDappSearchState():
return $default(_that.status,_that.query,_that.dapps,_that.filteredDapps,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DexDappSearchStatus status,  String query,  List<DexDapp> dapps,  List<DexDapp> filteredDapps,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _DexDappSearchState() when $default != null:
return $default(_that.status,_that.query,_that.dapps,_that.filteredDapps,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _DexDappSearchState extends DexDappSearchState {
  const _DexDappSearchState({required this.status, this.query = '', final  List<DexDapp> dapps = const <DexDapp>[], final  List<DexDapp> filteredDapps = const <DexDapp>[], this.message}): _dapps = dapps,_filteredDapps = filteredDapps,super._();
  

@override final  DexDappSearchStatus status;
@override@JsonKey() final  String query;
 final  List<DexDapp> _dapps;
@override@JsonKey() List<DexDapp> get dapps {
  if (_dapps is EqualUnmodifiableListView) return _dapps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dapps);
}

 final  List<DexDapp> _filteredDapps;
@override@JsonKey() List<DexDapp> get filteredDapps {
  if (_filteredDapps is EqualUnmodifiableListView) return _filteredDapps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredDapps);
}

@override final  String? message;

/// Create a copy of DexDappSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexDappSearchStateCopyWith<_DexDappSearchState> get copyWith => __$DexDappSearchStateCopyWithImpl<_DexDappSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexDappSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._dapps, _dapps)&&const DeepCollectionEquality().equals(other._filteredDapps, _filteredDapps)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,const DeepCollectionEquality().hash(_dapps),const DeepCollectionEquality().hash(_filteredDapps),message);

@override
String toString() {
  return 'DexDappSearchState(status: $status, query: $query, dapps: $dapps, filteredDapps: $filteredDapps, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DexDappSearchStateCopyWith<$Res> implements $DexDappSearchStateCopyWith<$Res> {
  factory _$DexDappSearchStateCopyWith(_DexDappSearchState value, $Res Function(_DexDappSearchState) _then) = __$DexDappSearchStateCopyWithImpl;
@override @useResult
$Res call({
 DexDappSearchStatus status, String query, List<DexDapp> dapps, List<DexDapp> filteredDapps, String? message
});




}
/// @nodoc
class __$DexDappSearchStateCopyWithImpl<$Res>
    implements _$DexDappSearchStateCopyWith<$Res> {
  __$DexDappSearchStateCopyWithImpl(this._self, this._then);

  final _DexDappSearchState _self;
  final $Res Function(_DexDappSearchState) _then;

/// Create a copy of DexDappSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,Object? dapps = null,Object? filteredDapps = null,Object? message = freezed,}) {
  return _then(_DexDappSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DexDappSearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,dapps: null == dapps ? _self._dapps : dapps // ignore: cast_nullable_to_non_nullable
as List<DexDapp>,filteredDapps: null == filteredDapps ? _self._filteredDapps : filteredDapps // ignore: cast_nullable_to_non_nullable
as List<DexDapp>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
