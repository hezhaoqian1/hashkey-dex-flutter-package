// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'misc_dapp_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MiscDappDto {

@JsonKey(fromJson: _miscDappReadString) String get name;@JsonKey(name: 'link', fromJson: _miscDappReadString) String get url;@JsonKey(fromJson: _miscDappReadString) String get description;@JsonKey(name: 'icon', fromJson: _miscDappReadNullableString) String? get iconUrl;
/// Create a copy of MiscDappDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MiscDappDtoCopyWith<MiscDappDto> get copyWith => _$MiscDappDtoCopyWithImpl<MiscDappDto>(this as MiscDappDto, _$identity);

  /// Serializes this MiscDappDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MiscDappDto&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url,description,iconUrl);

@override
String toString() {
  return 'MiscDappDto(name: $name, url: $url, description: $description, iconUrl: $iconUrl)';
}


}

/// @nodoc
abstract mixin class $MiscDappDtoCopyWith<$Res>  {
  factory $MiscDappDtoCopyWith(MiscDappDto value, $Res Function(MiscDappDto) _then) = _$MiscDappDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _miscDappReadString) String name,@JsonKey(name: 'link', fromJson: _miscDappReadString) String url,@JsonKey(fromJson: _miscDappReadString) String description,@JsonKey(name: 'icon', fromJson: _miscDappReadNullableString) String? iconUrl
});




}
/// @nodoc
class _$MiscDappDtoCopyWithImpl<$Res>
    implements $MiscDappDtoCopyWith<$Res> {
  _$MiscDappDtoCopyWithImpl(this._self, this._then);

  final MiscDappDto _self;
  final $Res Function(MiscDappDto) _then;

/// Create a copy of MiscDappDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,Object? description = null,Object? iconUrl = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MiscDappDto].
extension MiscDappDtoPatterns on MiscDappDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MiscDappDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MiscDappDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MiscDappDto value)  $default,){
final _that = this;
switch (_that) {
case _MiscDappDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MiscDappDto value)?  $default,){
final _that = this;
switch (_that) {
case _MiscDappDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _miscDappReadString)  String name, @JsonKey(name: 'link', fromJson: _miscDappReadString)  String url, @JsonKey(fromJson: _miscDappReadString)  String description, @JsonKey(name: 'icon', fromJson: _miscDappReadNullableString)  String? iconUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MiscDappDto() when $default != null:
return $default(_that.name,_that.url,_that.description,_that.iconUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _miscDappReadString)  String name, @JsonKey(name: 'link', fromJson: _miscDappReadString)  String url, @JsonKey(fromJson: _miscDappReadString)  String description, @JsonKey(name: 'icon', fromJson: _miscDappReadNullableString)  String? iconUrl)  $default,) {final _that = this;
switch (_that) {
case _MiscDappDto():
return $default(_that.name,_that.url,_that.description,_that.iconUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _miscDappReadString)  String name, @JsonKey(name: 'link', fromJson: _miscDappReadString)  String url, @JsonKey(fromJson: _miscDappReadString)  String description, @JsonKey(name: 'icon', fromJson: _miscDappReadNullableString)  String? iconUrl)?  $default,) {final _that = this;
switch (_that) {
case _MiscDappDto() when $default != null:
return $default(_that.name,_that.url,_that.description,_that.iconUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MiscDappDto implements MiscDappDto {
  const _MiscDappDto({@JsonKey(fromJson: _miscDappReadString) this.name = '', @JsonKey(name: 'link', fromJson: _miscDappReadString) this.url = '', @JsonKey(fromJson: _miscDappReadString) this.description = '', @JsonKey(name: 'icon', fromJson: _miscDappReadNullableString) this.iconUrl});
  factory _MiscDappDto.fromJson(Map<String, dynamic> json) => _$MiscDappDtoFromJson(json);

@override@JsonKey(fromJson: _miscDappReadString) final  String name;
@override@JsonKey(name: 'link', fromJson: _miscDappReadString) final  String url;
@override@JsonKey(fromJson: _miscDappReadString) final  String description;
@override@JsonKey(name: 'icon', fromJson: _miscDappReadNullableString) final  String? iconUrl;

/// Create a copy of MiscDappDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MiscDappDtoCopyWith<_MiscDappDto> get copyWith => __$MiscDappDtoCopyWithImpl<_MiscDappDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MiscDappDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MiscDappDto&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,url,description,iconUrl);

@override
String toString() {
  return 'MiscDappDto(name: $name, url: $url, description: $description, iconUrl: $iconUrl)';
}


}

/// @nodoc
abstract mixin class _$MiscDappDtoCopyWith<$Res> implements $MiscDappDtoCopyWith<$Res> {
  factory _$MiscDappDtoCopyWith(_MiscDappDto value, $Res Function(_MiscDappDto) _then) = __$MiscDappDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _miscDappReadString) String name,@JsonKey(name: 'link', fromJson: _miscDappReadString) String url,@JsonKey(fromJson: _miscDappReadString) String description,@JsonKey(name: 'icon', fromJson: _miscDappReadNullableString) String? iconUrl
});




}
/// @nodoc
class __$MiscDappDtoCopyWithImpl<$Res>
    implements _$MiscDappDtoCopyWith<$Res> {
  __$MiscDappDtoCopyWithImpl(this._self, this._then);

  final _MiscDappDto _self;
  final $Res Function(_MiscDappDto) _then;

/// Create a copy of MiscDappDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,Object? description = null,Object? iconUrl = freezed,}) {
  return _then(_MiscDappDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
