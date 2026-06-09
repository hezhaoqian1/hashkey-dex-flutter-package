// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solana_token_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SolanaTokenMetadata {

 String get symbol; String get name; int get decimals;
/// Create a copy of SolanaTokenMetadata
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SolanaTokenMetadataCopyWith<SolanaTokenMetadata> get copyWith => _$SolanaTokenMetadataCopyWithImpl<SolanaTokenMetadata>(this as SolanaTokenMetadata, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SolanaTokenMetadata&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals));
}


@override
int get hashCode => Object.hash(runtimeType,symbol,name,decimals);

@override
String toString() {
  return 'SolanaTokenMetadata(symbol: $symbol, name: $name, decimals: $decimals)';
}


}

/// @nodoc
abstract mixin class $SolanaTokenMetadataCopyWith<$Res>  {
  factory $SolanaTokenMetadataCopyWith(SolanaTokenMetadata value, $Res Function(SolanaTokenMetadata) _then) = _$SolanaTokenMetadataCopyWithImpl;
@useResult
$Res call({
 String symbol, String name, int decimals
});




}
/// @nodoc
class _$SolanaTokenMetadataCopyWithImpl<$Res>
    implements $SolanaTokenMetadataCopyWith<$Res> {
  _$SolanaTokenMetadataCopyWithImpl(this._self, this._then);

  final SolanaTokenMetadata _self;
  final $Res Function(SolanaTokenMetadata) _then;

/// Create a copy of SolanaTokenMetadata
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? symbol = null,Object? name = null,Object? decimals = null,}) {
  return _then(_self.copyWith(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SolanaTokenMetadata].
extension SolanaTokenMetadataPatterns on SolanaTokenMetadata {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SolanaTokenMetadata value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SolanaTokenMetadata() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SolanaTokenMetadata value)  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenMetadata():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SolanaTokenMetadata value)?  $default,){
final _that = this;
switch (_that) {
case _SolanaTokenMetadata() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String symbol,  String name,  int decimals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SolanaTokenMetadata() when $default != null:
return $default(_that.symbol,_that.name,_that.decimals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String symbol,  String name,  int decimals)  $default,) {final _that = this;
switch (_that) {
case _SolanaTokenMetadata():
return $default(_that.symbol,_that.name,_that.decimals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String symbol,  String name,  int decimals)?  $default,) {final _that = this;
switch (_that) {
case _SolanaTokenMetadata() when $default != null:
return $default(_that.symbol,_that.name,_that.decimals);case _:
  return null;

}
}

}

/// @nodoc


class _SolanaTokenMetadata implements SolanaTokenMetadata {
  const _SolanaTokenMetadata({required this.symbol, required this.name, required this.decimals});
  

@override final  String symbol;
@override final  String name;
@override final  int decimals;

/// Create a copy of SolanaTokenMetadata
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SolanaTokenMetadataCopyWith<_SolanaTokenMetadata> get copyWith => __$SolanaTokenMetadataCopyWithImpl<_SolanaTokenMetadata>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SolanaTokenMetadata&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.name, name) || other.name == name)&&(identical(other.decimals, decimals) || other.decimals == decimals));
}


@override
int get hashCode => Object.hash(runtimeType,symbol,name,decimals);

@override
String toString() {
  return 'SolanaTokenMetadata(symbol: $symbol, name: $name, decimals: $decimals)';
}


}

/// @nodoc
abstract mixin class _$SolanaTokenMetadataCopyWith<$Res> implements $SolanaTokenMetadataCopyWith<$Res> {
  factory _$SolanaTokenMetadataCopyWith(_SolanaTokenMetadata value, $Res Function(_SolanaTokenMetadata) _then) = __$SolanaTokenMetadataCopyWithImpl;
@override @useResult
$Res call({
 String symbol, String name, int decimals
});




}
/// @nodoc
class __$SolanaTokenMetadataCopyWithImpl<$Res>
    implements _$SolanaTokenMetadataCopyWith<$Res> {
  __$SolanaTokenMetadataCopyWithImpl(this._self, this._then);

  final _SolanaTokenMetadata _self;
  final $Res Function(_SolanaTokenMetadata) _then;

/// Create a copy of SolanaTokenMetadata
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? symbol = null,Object? name = null,Object? decimals = null,}) {
  return _then(_SolanaTokenMetadata(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,decimals: null == decimals ? _self.decimals : decimals // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
