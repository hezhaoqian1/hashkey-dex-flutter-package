// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dapp_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DexDapp {

 String get id; String get name; String get url; String get category; String get description; String? get iconUrl;
/// Create a copy of DexDapp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexDappCopyWith<DexDapp> get copyWith => _$DexDappCopyWithImpl<DexDapp>(this as DexDapp, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexDapp&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,url,category,description,iconUrl);

@override
String toString() {
  return 'DexDapp(id: $id, name: $name, url: $url, category: $category, description: $description, iconUrl: $iconUrl)';
}


}

/// @nodoc
abstract mixin class $DexDappCopyWith<$Res>  {
  factory $DexDappCopyWith(DexDapp value, $Res Function(DexDapp) _then) = _$DexDappCopyWithImpl;
@useResult
$Res call({
 String id, String name, String url, String category, String description, String? iconUrl
});




}
/// @nodoc
class _$DexDappCopyWithImpl<$Res>
    implements $DexDappCopyWith<$Res> {
  _$DexDappCopyWithImpl(this._self, this._then);

  final DexDapp _self;
  final $Res Function(DexDapp) _then;

/// Create a copy of DexDapp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? url = null,Object? category = null,Object? description = null,Object? iconUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DexDapp].
extension DexDappPatterns on DexDapp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexDapp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexDapp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexDapp value)  $default,){
final _that = this;
switch (_that) {
case _DexDapp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexDapp value)?  $default,){
final _that = this;
switch (_that) {
case _DexDapp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String url,  String category,  String description,  String? iconUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexDapp() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.category,_that.description,_that.iconUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String url,  String category,  String description,  String? iconUrl)  $default,) {final _that = this;
switch (_that) {
case _DexDapp():
return $default(_that.id,_that.name,_that.url,_that.category,_that.description,_that.iconUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String url,  String category,  String description,  String? iconUrl)?  $default,) {final _that = this;
switch (_that) {
case _DexDapp() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.category,_that.description,_that.iconUrl);case _:
  return null;

}
}

}

/// @nodoc


class _DexDapp implements DexDapp {
  const _DexDapp({required this.id, required this.name, required this.url, this.category = '', this.description = '', this.iconUrl});
  

@override final  String id;
@override final  String name;
@override final  String url;
@override@JsonKey() final  String category;
@override@JsonKey() final  String description;
@override final  String? iconUrl;

/// Create a copy of DexDapp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexDappCopyWith<_DexDapp> get copyWith => __$DexDappCopyWithImpl<_DexDapp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexDapp&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,url,category,description,iconUrl);

@override
String toString() {
  return 'DexDapp(id: $id, name: $name, url: $url, category: $category, description: $description, iconUrl: $iconUrl)';
}


}

/// @nodoc
abstract mixin class _$DexDappCopyWith<$Res> implements $DexDappCopyWith<$Res> {
  factory _$DexDappCopyWith(_DexDapp value, $Res Function(_DexDapp) _then) = __$DexDappCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String url, String category, String description, String? iconUrl
});




}
/// @nodoc
class __$DexDappCopyWithImpl<$Res>
    implements _$DexDappCopyWith<$Res> {
  __$DexDappCopyWithImpl(this._self, this._then);

  final _DexDapp _self;
  final $Res Function(_DexDapp) _then;

/// Create a copy of DexDapp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? url = null,Object? category = null,Object? description = null,Object? iconUrl = freezed,}) {
  return _then(_DexDapp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
