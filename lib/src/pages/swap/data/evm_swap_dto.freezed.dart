// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_swap_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EvmSwapUserContextDto {

 String get wallet;
/// Create a copy of EvmSwapUserContextDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapUserContextDtoCopyWith<EvmSwapUserContextDto> get copyWith => _$EvmSwapUserContextDtoCopyWithImpl<EvmSwapUserContextDto>(this as EvmSwapUserContextDto, _$identity);

  /// Serializes this EvmSwapUserContextDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapUserContextDto&&(identical(other.wallet, wallet) || other.wallet == wallet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wallet);

@override
String toString() {
  return 'EvmSwapUserContextDto(wallet: $wallet)';
}


}

/// @nodoc
abstract mixin class $EvmSwapUserContextDtoCopyWith<$Res>  {
  factory $EvmSwapUserContextDtoCopyWith(EvmSwapUserContextDto value, $Res Function(EvmSwapUserContextDto) _then) = _$EvmSwapUserContextDtoCopyWithImpl;
@useResult
$Res call({
 String wallet
});




}
/// @nodoc
class _$EvmSwapUserContextDtoCopyWithImpl<$Res>
    implements $EvmSwapUserContextDtoCopyWith<$Res> {
  _$EvmSwapUserContextDtoCopyWithImpl(this._self, this._then);

  final EvmSwapUserContextDto _self;
  final $Res Function(EvmSwapUserContextDto) _then;

/// Create a copy of EvmSwapUserContextDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = null,}) {
  return _then(_self.copyWith(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapUserContextDto].
extension EvmSwapUserContextDtoPatterns on EvmSwapUserContextDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapUserContextDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapUserContextDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapUserContextDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapUserContextDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapUserContextDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapUserContextDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String wallet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapUserContextDto() when $default != null:
return $default(_that.wallet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String wallet)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapUserContextDto():
return $default(_that.wallet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String wallet)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapUserContextDto() when $default != null:
return $default(_that.wallet);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapUserContextDto implements EvmSwapUserContextDto {
  const _EvmSwapUserContextDto({required this.wallet});
  factory _EvmSwapUserContextDto.fromJson(Map<String, dynamic> json) => _$EvmSwapUserContextDtoFromJson(json);

@override final  String wallet;

/// Create a copy of EvmSwapUserContextDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapUserContextDtoCopyWith<_EvmSwapUserContextDto> get copyWith => __$EvmSwapUserContextDtoCopyWithImpl<_EvmSwapUserContextDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapUserContextDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapUserContextDto&&(identical(other.wallet, wallet) || other.wallet == wallet));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wallet);

@override
String toString() {
  return 'EvmSwapUserContextDto(wallet: $wallet)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapUserContextDtoCopyWith<$Res> implements $EvmSwapUserContextDtoCopyWith<$Res> {
  factory _$EvmSwapUserContextDtoCopyWith(_EvmSwapUserContextDto value, $Res Function(_EvmSwapUserContextDto) _then) = __$EvmSwapUserContextDtoCopyWithImpl;
@override @useResult
$Res call({
 String wallet
});




}
/// @nodoc
class __$EvmSwapUserContextDtoCopyWithImpl<$Res>
    implements _$EvmSwapUserContextDtoCopyWith<$Res> {
  __$EvmSwapUserContextDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapUserContextDto _self;
  final $Res Function(_EvmSwapUserContextDto) _then;

/// Create a copy of EvmSwapUserContextDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = null,}) {
  return _then(_EvmSwapUserContextDto(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EvmSwapQuotePayloadDto {

 String get inputMint; String get outputMint; String get amount; int get slippageBps; bool get onlyDirectRoutes;
/// Create a copy of EvmSwapQuotePayloadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuotePayloadDtoCopyWith<EvmSwapQuotePayloadDto> get copyWith => _$EvmSwapQuotePayloadDtoCopyWithImpl<EvmSwapQuotePayloadDto>(this as EvmSwapQuotePayloadDto, _$identity);

  /// Serializes this EvmSwapQuotePayloadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuotePayloadDto&&(identical(other.inputMint, inputMint) || other.inputMint == inputMint)&&(identical(other.outputMint, outputMint) || other.outputMint == outputMint)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.onlyDirectRoutes, onlyDirectRoutes) || other.onlyDirectRoutes == onlyDirectRoutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inputMint,outputMint,amount,slippageBps,onlyDirectRoutes);

@override
String toString() {
  return 'EvmSwapQuotePayloadDto(inputMint: $inputMint, outputMint: $outputMint, amount: $amount, slippageBps: $slippageBps, onlyDirectRoutes: $onlyDirectRoutes)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuotePayloadDtoCopyWith<$Res>  {
  factory $EvmSwapQuotePayloadDtoCopyWith(EvmSwapQuotePayloadDto value, $Res Function(EvmSwapQuotePayloadDto) _then) = _$EvmSwapQuotePayloadDtoCopyWithImpl;
@useResult
$Res call({
 String inputMint, String outputMint, String amount, int slippageBps, bool onlyDirectRoutes
});




}
/// @nodoc
class _$EvmSwapQuotePayloadDtoCopyWithImpl<$Res>
    implements $EvmSwapQuotePayloadDtoCopyWith<$Res> {
  _$EvmSwapQuotePayloadDtoCopyWithImpl(this._self, this._then);

  final EvmSwapQuotePayloadDto _self;
  final $Res Function(EvmSwapQuotePayloadDto) _then;

/// Create a copy of EvmSwapQuotePayloadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inputMint = null,Object? outputMint = null,Object? amount = null,Object? slippageBps = null,Object? onlyDirectRoutes = null,}) {
  return _then(_self.copyWith(
inputMint: null == inputMint ? _self.inputMint : inputMint // ignore: cast_nullable_to_non_nullable
as String,outputMint: null == outputMint ? _self.outputMint : outputMint // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,onlyDirectRoutes: null == onlyDirectRoutes ? _self.onlyDirectRoutes : onlyDirectRoutes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapQuotePayloadDto].
extension EvmSwapQuotePayloadDtoPatterns on EvmSwapQuotePayloadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuotePayloadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuotePayloadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuotePayloadDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuotePayloadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuotePayloadDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuotePayloadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inputMint,  String outputMint,  String amount,  int slippageBps,  bool onlyDirectRoutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuotePayloadDto() when $default != null:
return $default(_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inputMint,  String outputMint,  String amount,  int slippageBps,  bool onlyDirectRoutes)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuotePayloadDto():
return $default(_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inputMint,  String outputMint,  String amount,  int slippageBps,  bool onlyDirectRoutes)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuotePayloadDto() when $default != null:
return $default(_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapQuotePayloadDto implements EvmSwapQuotePayloadDto {
  const _EvmSwapQuotePayloadDto({required this.inputMint, required this.outputMint, required this.amount, required this.slippageBps, required this.onlyDirectRoutes});
  factory _EvmSwapQuotePayloadDto.fromJson(Map<String, dynamic> json) => _$EvmSwapQuotePayloadDtoFromJson(json);

@override final  String inputMint;
@override final  String outputMint;
@override final  String amount;
@override final  int slippageBps;
@override final  bool onlyDirectRoutes;

/// Create a copy of EvmSwapQuotePayloadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuotePayloadDtoCopyWith<_EvmSwapQuotePayloadDto> get copyWith => __$EvmSwapQuotePayloadDtoCopyWithImpl<_EvmSwapQuotePayloadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapQuotePayloadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuotePayloadDto&&(identical(other.inputMint, inputMint) || other.inputMint == inputMint)&&(identical(other.outputMint, outputMint) || other.outputMint == outputMint)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.onlyDirectRoutes, onlyDirectRoutes) || other.onlyDirectRoutes == onlyDirectRoutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inputMint,outputMint,amount,slippageBps,onlyDirectRoutes);

@override
String toString() {
  return 'EvmSwapQuotePayloadDto(inputMint: $inputMint, outputMint: $outputMint, amount: $amount, slippageBps: $slippageBps, onlyDirectRoutes: $onlyDirectRoutes)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuotePayloadDtoCopyWith<$Res> implements $EvmSwapQuotePayloadDtoCopyWith<$Res> {
  factory _$EvmSwapQuotePayloadDtoCopyWith(_EvmSwapQuotePayloadDto value, $Res Function(_EvmSwapQuotePayloadDto) _then) = __$EvmSwapQuotePayloadDtoCopyWithImpl;
@override @useResult
$Res call({
 String inputMint, String outputMint, String amount, int slippageBps, bool onlyDirectRoutes
});




}
/// @nodoc
class __$EvmSwapQuotePayloadDtoCopyWithImpl<$Res>
    implements _$EvmSwapQuotePayloadDtoCopyWith<$Res> {
  __$EvmSwapQuotePayloadDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapQuotePayloadDto _self;
  final $Res Function(_EvmSwapQuotePayloadDto) _then;

/// Create a copy of EvmSwapQuotePayloadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inputMint = null,Object? outputMint = null,Object? amount = null,Object? slippageBps = null,Object? onlyDirectRoutes = null,}) {
  return _then(_EvmSwapQuotePayloadDto(
inputMint: null == inputMint ? _self.inputMint : inputMint // ignore: cast_nullable_to_non_nullable
as String,outputMint: null == outputMint ? _self.outputMint : outputMint // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,onlyDirectRoutes: null == onlyDirectRoutes ? _self.onlyDirectRoutes : onlyDirectRoutes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$EvmSwapQuoteRequestDto {

 String get aggregator;@JsonKey(name: 'chainId') String get chainId; EvmSwapUserContextDto get userContext; EvmSwapQuotePayloadDto get quoteRequest;
/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuoteRequestDtoCopyWith<EvmSwapQuoteRequestDto> get copyWith => _$EvmSwapQuoteRequestDtoCopyWithImpl<EvmSwapQuoteRequestDto>(this as EvmSwapQuoteRequestDto, _$identity);

  /// Serializes this EvmSwapQuoteRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuoteRequestDto&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.userContext, userContext) || other.userContext == userContext)&&(identical(other.quoteRequest, quoteRequest) || other.quoteRequest == quoteRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aggregator,chainId,userContext,quoteRequest);

@override
String toString() {
  return 'EvmSwapQuoteRequestDto(aggregator: $aggregator, chainId: $chainId, userContext: $userContext, quoteRequest: $quoteRequest)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuoteRequestDtoCopyWith<$Res>  {
  factory $EvmSwapQuoteRequestDtoCopyWith(EvmSwapQuoteRequestDto value, $Res Function(EvmSwapQuoteRequestDto) _then) = _$EvmSwapQuoteRequestDtoCopyWithImpl;
@useResult
$Res call({
 String aggregator,@JsonKey(name: 'chainId') String chainId, EvmSwapUserContextDto userContext, EvmSwapQuotePayloadDto quoteRequest
});


$EvmSwapUserContextDtoCopyWith<$Res> get userContext;$EvmSwapQuotePayloadDtoCopyWith<$Res> get quoteRequest;

}
/// @nodoc
class _$EvmSwapQuoteRequestDtoCopyWithImpl<$Res>
    implements $EvmSwapQuoteRequestDtoCopyWith<$Res> {
  _$EvmSwapQuoteRequestDtoCopyWithImpl(this._self, this._then);

  final EvmSwapQuoteRequestDto _self;
  final $Res Function(EvmSwapQuoteRequestDto) _then;

/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aggregator = null,Object? chainId = null,Object? userContext = null,Object? quoteRequest = null,}) {
  return _then(_self.copyWith(
aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,userContext: null == userContext ? _self.userContext : userContext // ignore: cast_nullable_to_non_nullable
as EvmSwapUserContextDto,quoteRequest: null == quoteRequest ? _self.quoteRequest : quoteRequest // ignore: cast_nullable_to_non_nullable
as EvmSwapQuotePayloadDto,
  ));
}
/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapUserContextDtoCopyWith<$Res> get userContext {

  return $EvmSwapUserContextDtoCopyWith<$Res>(_self.userContext, (value) {
    return _then(_self.copyWith(userContext: value));
  });
}/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuotePayloadDtoCopyWith<$Res> get quoteRequest {

  return $EvmSwapQuotePayloadDtoCopyWith<$Res>(_self.quoteRequest, (value) {
    return _then(_self.copyWith(quoteRequest: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvmSwapQuoteRequestDto].
extension EvmSwapQuoteRequestDtoPatterns on EvmSwapQuoteRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuoteRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuoteRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuoteRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuoteRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String aggregator, @JsonKey(name: 'chainId')  String chainId,  EvmSwapUserContextDto userContext,  EvmSwapQuotePayloadDto quoteRequest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuoteRequestDto() when $default != null:
return $default(_that.aggregator,_that.chainId,_that.userContext,_that.quoteRequest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String aggregator, @JsonKey(name: 'chainId')  String chainId,  EvmSwapUserContextDto userContext,  EvmSwapQuotePayloadDto quoteRequest)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteRequestDto():
return $default(_that.aggregator,_that.chainId,_that.userContext,_that.quoteRequest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String aggregator, @JsonKey(name: 'chainId')  String chainId,  EvmSwapUserContextDto userContext,  EvmSwapQuotePayloadDto quoteRequest)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteRequestDto() when $default != null:
return $default(_that.aggregator,_that.chainId,_that.userContext,_that.quoteRequest);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _EvmSwapQuoteRequestDto implements EvmSwapQuoteRequestDto {
  const _EvmSwapQuoteRequestDto({required this.aggregator, @JsonKey(name: 'chainId') required this.chainId, required this.userContext, required this.quoteRequest});
  factory _EvmSwapQuoteRequestDto.fromJson(Map<String, dynamic> json) => _$EvmSwapQuoteRequestDtoFromJson(json);

@override final  String aggregator;
@override@JsonKey(name: 'chainId') final  String chainId;
@override final  EvmSwapUserContextDto userContext;
@override final  EvmSwapQuotePayloadDto quoteRequest;

/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuoteRequestDtoCopyWith<_EvmSwapQuoteRequestDto> get copyWith => __$EvmSwapQuoteRequestDtoCopyWithImpl<_EvmSwapQuoteRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapQuoteRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuoteRequestDto&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.userContext, userContext) || other.userContext == userContext)&&(identical(other.quoteRequest, quoteRequest) || other.quoteRequest == quoteRequest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aggregator,chainId,userContext,quoteRequest);

@override
String toString() {
  return 'EvmSwapQuoteRequestDto(aggregator: $aggregator, chainId: $chainId, userContext: $userContext, quoteRequest: $quoteRequest)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuoteRequestDtoCopyWith<$Res> implements $EvmSwapQuoteRequestDtoCopyWith<$Res> {
  factory _$EvmSwapQuoteRequestDtoCopyWith(_EvmSwapQuoteRequestDto value, $Res Function(_EvmSwapQuoteRequestDto) _then) = __$EvmSwapQuoteRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String aggregator,@JsonKey(name: 'chainId') String chainId, EvmSwapUserContextDto userContext, EvmSwapQuotePayloadDto quoteRequest
});


@override $EvmSwapUserContextDtoCopyWith<$Res> get userContext;@override $EvmSwapQuotePayloadDtoCopyWith<$Res> get quoteRequest;

}
/// @nodoc
class __$EvmSwapQuoteRequestDtoCopyWithImpl<$Res>
    implements _$EvmSwapQuoteRequestDtoCopyWith<$Res> {
  __$EvmSwapQuoteRequestDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapQuoteRequestDto _self;
  final $Res Function(_EvmSwapQuoteRequestDto) _then;

/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aggregator = null,Object? chainId = null,Object? userContext = null,Object? quoteRequest = null,}) {
  return _then(_EvmSwapQuoteRequestDto(
aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,userContext: null == userContext ? _self.userContext : userContext // ignore: cast_nullable_to_non_nullable
as EvmSwapUserContextDto,quoteRequest: null == quoteRequest ? _self.quoteRequest : quoteRequest // ignore: cast_nullable_to_non_nullable
as EvmSwapQuotePayloadDto,
  ));
}

/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapUserContextDtoCopyWith<$Res> get userContext {

  return $EvmSwapUserContextDtoCopyWith<$Res>(_self.userContext, (value) {
    return _then(_self.copyWith(userContext: value));
  });
}/// Create a copy of EvmSwapQuoteRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuotePayloadDtoCopyWith<$Res> get quoteRequest {

  return $EvmSwapQuotePayloadDtoCopyWith<$Res>(_self.quoteRequest, (value) {
    return _then(_self.copyWith(quoteRequest: value));
  });
}
}


/// @nodoc
mixin _$EvmSwapBuildRequestDto {

 String get aggregator;@JsonKey(name: 'chainId') String get chainId;@JsonKey(name: 'aggregatorPayload') Map<String, dynamic> get aggregatorPayload;@JsonKey(name: 'userPublicKey') String get userPublicKey;@JsonKey(name: 'chainSpecific') Map<String, dynamic> get chainSpecific;@JsonKey(name: 'source_address') String get sourceAddress;
/// Create a copy of EvmSwapBuildRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapBuildRequestDtoCopyWith<EvmSwapBuildRequestDto> get copyWith => _$EvmSwapBuildRequestDtoCopyWithImpl<EvmSwapBuildRequestDto>(this as EvmSwapBuildRequestDto, _$identity);

  /// Serializes this EvmSwapBuildRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapBuildRequestDto&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&const DeepCollectionEquality().equals(other.aggregatorPayload, aggregatorPayload)&&(identical(other.userPublicKey, userPublicKey) || other.userPublicKey == userPublicKey)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific)&&(identical(other.sourceAddress, sourceAddress) || other.sourceAddress == sourceAddress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aggregator,chainId,const DeepCollectionEquality().hash(aggregatorPayload),userPublicKey,const DeepCollectionEquality().hash(chainSpecific),sourceAddress);

@override
String toString() {
  return 'EvmSwapBuildRequestDto(aggregator: $aggregator, chainId: $chainId, aggregatorPayload: $aggregatorPayload, userPublicKey: $userPublicKey, chainSpecific: $chainSpecific, sourceAddress: $sourceAddress)';
}


}

/// @nodoc
abstract mixin class $EvmSwapBuildRequestDtoCopyWith<$Res>  {
  factory $EvmSwapBuildRequestDtoCopyWith(EvmSwapBuildRequestDto value, $Res Function(EvmSwapBuildRequestDto) _then) = _$EvmSwapBuildRequestDtoCopyWithImpl;
@useResult
$Res call({
 String aggregator,@JsonKey(name: 'chainId') String chainId,@JsonKey(name: 'aggregatorPayload') Map<String, dynamic> aggregatorPayload,@JsonKey(name: 'userPublicKey') String userPublicKey,@JsonKey(name: 'chainSpecific') Map<String, dynamic> chainSpecific,@JsonKey(name: 'source_address') String sourceAddress
});




}
/// @nodoc
class _$EvmSwapBuildRequestDtoCopyWithImpl<$Res>
    implements $EvmSwapBuildRequestDtoCopyWith<$Res> {
  _$EvmSwapBuildRequestDtoCopyWithImpl(this._self, this._then);

  final EvmSwapBuildRequestDto _self;
  final $Res Function(EvmSwapBuildRequestDto) _then;

/// Create a copy of EvmSwapBuildRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aggregator = null,Object? chainId = null,Object? aggregatorPayload = null,Object? userPublicKey = null,Object? chainSpecific = null,Object? sourceAddress = null,}) {
  return _then(_self.copyWith(
aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,aggregatorPayload: null == aggregatorPayload ? _self.aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,userPublicKey: null == userPublicKey ? _self.userPublicKey : userPublicKey // ignore: cast_nullable_to_non_nullable
as String,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,sourceAddress: null == sourceAddress ? _self.sourceAddress : sourceAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapBuildRequestDto].
extension EvmSwapBuildRequestDtoPatterns on EvmSwapBuildRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapBuildRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapBuildRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapBuildRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapBuildRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String aggregator, @JsonKey(name: 'chainId')  String chainId, @JsonKey(name: 'aggregatorPayload')  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'userPublicKey')  String userPublicKey, @JsonKey(name: 'chainSpecific')  Map<String, dynamic> chainSpecific, @JsonKey(name: 'source_address')  String sourceAddress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapBuildRequestDto() when $default != null:
return $default(_that.aggregator,_that.chainId,_that.aggregatorPayload,_that.userPublicKey,_that.chainSpecific,_that.sourceAddress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String aggregator, @JsonKey(name: 'chainId')  String chainId, @JsonKey(name: 'aggregatorPayload')  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'userPublicKey')  String userPublicKey, @JsonKey(name: 'chainSpecific')  Map<String, dynamic> chainSpecific, @JsonKey(name: 'source_address')  String sourceAddress)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildRequestDto():
return $default(_that.aggregator,_that.chainId,_that.aggregatorPayload,_that.userPublicKey,_that.chainSpecific,_that.sourceAddress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String aggregator, @JsonKey(name: 'chainId')  String chainId, @JsonKey(name: 'aggregatorPayload')  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'userPublicKey')  String userPublicKey, @JsonKey(name: 'chainSpecific')  Map<String, dynamic> chainSpecific, @JsonKey(name: 'source_address')  String sourceAddress)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildRequestDto() when $default != null:
return $default(_that.aggregator,_that.chainId,_that.aggregatorPayload,_that.userPublicKey,_that.chainSpecific,_that.sourceAddress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapBuildRequestDto implements EvmSwapBuildRequestDto {
  const _EvmSwapBuildRequestDto({required this.aggregator, @JsonKey(name: 'chainId') required this.chainId, @JsonKey(name: 'aggregatorPayload') required final  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'userPublicKey') required this.userPublicKey, @JsonKey(name: 'chainSpecific') required final  Map<String, dynamic> chainSpecific, @JsonKey(name: 'source_address') required this.sourceAddress}): _aggregatorPayload = aggregatorPayload,_chainSpecific = chainSpecific;
  factory _EvmSwapBuildRequestDto.fromJson(Map<String, dynamic> json) => _$EvmSwapBuildRequestDtoFromJson(json);

@override final  String aggregator;
@override@JsonKey(name: 'chainId') final  String chainId;
 final  Map<String, dynamic> _aggregatorPayload;
@override@JsonKey(name: 'aggregatorPayload') Map<String, dynamic> get aggregatorPayload {
  if (_aggregatorPayload is EqualUnmodifiableMapView) return _aggregatorPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aggregatorPayload);
}

@override@JsonKey(name: 'userPublicKey') final  String userPublicKey;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey(name: 'chainSpecific') Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}

@override@JsonKey(name: 'source_address') final  String sourceAddress;

/// Create a copy of EvmSwapBuildRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapBuildRequestDtoCopyWith<_EvmSwapBuildRequestDto> get copyWith => __$EvmSwapBuildRequestDtoCopyWithImpl<_EvmSwapBuildRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapBuildRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapBuildRequestDto&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&const DeepCollectionEquality().equals(other._aggregatorPayload, _aggregatorPayload)&&(identical(other.userPublicKey, userPublicKey) || other.userPublicKey == userPublicKey)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific)&&(identical(other.sourceAddress, sourceAddress) || other.sourceAddress == sourceAddress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aggregator,chainId,const DeepCollectionEquality().hash(_aggregatorPayload),userPublicKey,const DeepCollectionEquality().hash(_chainSpecific),sourceAddress);

@override
String toString() {
  return 'EvmSwapBuildRequestDto(aggregator: $aggregator, chainId: $chainId, aggregatorPayload: $aggregatorPayload, userPublicKey: $userPublicKey, chainSpecific: $chainSpecific, sourceAddress: $sourceAddress)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapBuildRequestDtoCopyWith<$Res> implements $EvmSwapBuildRequestDtoCopyWith<$Res> {
  factory _$EvmSwapBuildRequestDtoCopyWith(_EvmSwapBuildRequestDto value, $Res Function(_EvmSwapBuildRequestDto) _then) = __$EvmSwapBuildRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String aggregator,@JsonKey(name: 'chainId') String chainId,@JsonKey(name: 'aggregatorPayload') Map<String, dynamic> aggregatorPayload,@JsonKey(name: 'userPublicKey') String userPublicKey,@JsonKey(name: 'chainSpecific') Map<String, dynamic> chainSpecific,@JsonKey(name: 'source_address') String sourceAddress
});




}
/// @nodoc
class __$EvmSwapBuildRequestDtoCopyWithImpl<$Res>
    implements _$EvmSwapBuildRequestDtoCopyWith<$Res> {
  __$EvmSwapBuildRequestDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapBuildRequestDto _self;
  final $Res Function(_EvmSwapBuildRequestDto) _then;

/// Create a copy of EvmSwapBuildRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aggregator = null,Object? chainId = null,Object? aggregatorPayload = null,Object? userPublicKey = null,Object? chainSpecific = null,Object? sourceAddress = null,}) {
  return _then(_EvmSwapBuildRequestDto(
aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,aggregatorPayload: null == aggregatorPayload ? _self._aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,userPublicKey: null == userPublicKey ? _self.userPublicKey : userPublicKey // ignore: cast_nullable_to_non_nullable
as String,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,sourceAddress: null == sourceAddress ? _self.sourceAddress : sourceAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EvmSwapSubmitRequestDto {

@JsonKey(name: 'chainId') String get chainId;@JsonKey(name: 'signedTransaction') String get signedTransaction;@JsonKey(name: 'txHash', includeIfNull: false) String? get txHash;@JsonKey(name: 'chainSpecific') Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapSubmitRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapSubmitRequestDtoCopyWith<EvmSwapSubmitRequestDto> get copyWith => _$EvmSwapSubmitRequestDtoCopyWithImpl<EvmSwapSubmitRequestDto>(this as EvmSwapSubmitRequestDto, _$identity);

  /// Serializes this EvmSwapSubmitRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapSubmitRequestDto&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.txHash, txHash) || other.txHash == txHash)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chainId,signedTransaction,txHash,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitRequestDto(chainId: $chainId, signedTransaction: $signedTransaction, txHash: $txHash, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapSubmitRequestDtoCopyWith<$Res>  {
  factory $EvmSwapSubmitRequestDtoCopyWith(EvmSwapSubmitRequestDto value, $Res Function(EvmSwapSubmitRequestDto) _then) = _$EvmSwapSubmitRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'chainId') String chainId,@JsonKey(name: 'signedTransaction') String signedTransaction,@JsonKey(name: 'txHash', includeIfNull: false) String? txHash,@JsonKey(name: 'chainSpecific') Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$EvmSwapSubmitRequestDtoCopyWithImpl<$Res>
    implements $EvmSwapSubmitRequestDtoCopyWith<$Res> {
  _$EvmSwapSubmitRequestDtoCopyWithImpl(this._self, this._then);

  final EvmSwapSubmitRequestDto _self;
  final $Res Function(EvmSwapSubmitRequestDto) _then;

/// Create a copy of EvmSwapSubmitRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainId = null,Object? signedTransaction = null,Object? txHash = freezed,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,txHash: freezed == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String?,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapSubmitRequestDto].
extension EvmSwapSubmitRequestDtoPatterns on EvmSwapSubmitRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapSubmitRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapSubmitRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapSubmitRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapSubmitRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'chainId')  String chainId, @JsonKey(name: 'signedTransaction')  String signedTransaction, @JsonKey(name: 'txHash', includeIfNull: false)  String? txHash, @JsonKey(name: 'chainSpecific')  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapSubmitRequestDto() when $default != null:
return $default(_that.chainId,_that.signedTransaction,_that.txHash,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'chainId')  String chainId, @JsonKey(name: 'signedTransaction')  String signedTransaction, @JsonKey(name: 'txHash', includeIfNull: false)  String? txHash, @JsonKey(name: 'chainSpecific')  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitRequestDto():
return $default(_that.chainId,_that.signedTransaction,_that.txHash,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'chainId')  String chainId, @JsonKey(name: 'signedTransaction')  String signedTransaction, @JsonKey(name: 'txHash', includeIfNull: false)  String? txHash, @JsonKey(name: 'chainSpecific')  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitRequestDto() when $default != null:
return $default(_that.chainId,_that.signedTransaction,_that.txHash,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapSubmitRequestDto implements EvmSwapSubmitRequestDto {
  const _EvmSwapSubmitRequestDto({@JsonKey(name: 'chainId') required this.chainId, @JsonKey(name: 'signedTransaction') required this.signedTransaction, @JsonKey(name: 'txHash', includeIfNull: false) this.txHash, @JsonKey(name: 'chainSpecific') required final  Map<String, dynamic> chainSpecific}): _chainSpecific = chainSpecific;
  factory _EvmSwapSubmitRequestDto.fromJson(Map<String, dynamic> json) => _$EvmSwapSubmitRequestDtoFromJson(json);

@override@JsonKey(name: 'chainId') final  String chainId;
@override@JsonKey(name: 'signedTransaction') final  String signedTransaction;
@override@JsonKey(name: 'txHash', includeIfNull: false) final  String? txHash;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey(name: 'chainSpecific') Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapSubmitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapSubmitRequestDtoCopyWith<_EvmSwapSubmitRequestDto> get copyWith => __$EvmSwapSubmitRequestDtoCopyWithImpl<_EvmSwapSubmitRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapSubmitRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapSubmitRequestDto&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.txHash, txHash) || other.txHash == txHash)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chainId,signedTransaction,txHash,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitRequestDto(chainId: $chainId, signedTransaction: $signedTransaction, txHash: $txHash, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapSubmitRequestDtoCopyWith<$Res> implements $EvmSwapSubmitRequestDtoCopyWith<$Res> {
  factory _$EvmSwapSubmitRequestDtoCopyWith(_EvmSwapSubmitRequestDto value, $Res Function(_EvmSwapSubmitRequestDto) _then) = __$EvmSwapSubmitRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'chainId') String chainId,@JsonKey(name: 'signedTransaction') String signedTransaction,@JsonKey(name: 'txHash', includeIfNull: false) String? txHash,@JsonKey(name: 'chainSpecific') Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$EvmSwapSubmitRequestDtoCopyWithImpl<$Res>
    implements _$EvmSwapSubmitRequestDtoCopyWith<$Res> {
  __$EvmSwapSubmitRequestDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapSubmitRequestDto _self;
  final $Res Function(_EvmSwapSubmitRequestDto) _then;

/// Create a copy of EvmSwapSubmitRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainId = null,Object? signedTransaction = null,Object? txHash = freezed,Object? chainSpecific = null,}) {
  return _then(_EvmSwapSubmitRequestDto(
chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,txHash: freezed == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String?,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$EvmSwapQuoteSummaryDto {

@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get inAmount;@JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get outAmount;@JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get priceImpactPct;@JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt) int get slippageBps;@JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) DateTime? get expiresAt;@JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get platformFeeBps;@JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get priorityFeeLamports;
/// Create a copy of EvmSwapQuoteSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuoteSummaryDtoCopyWith<EvmSwapQuoteSummaryDto> get copyWith => _$EvmSwapQuoteSummaryDtoCopyWithImpl<EvmSwapQuoteSummaryDto>(this as EvmSwapQuoteSummaryDto, _$identity);

  /// Serializes this EvmSwapQuoteSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuoteSummaryDto&&(identical(other.inAmount, inAmount) || other.inAmount == inAmount)&&(identical(other.outAmount, outAmount) || other.outAmount == outAmount)&&(identical(other.priceImpactPct, priceImpactPct) || other.priceImpactPct == priceImpactPct)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.platformFeeBps, platformFeeBps) || other.platformFeeBps == platformFeeBps)&&(identical(other.priorityFeeLamports, priorityFeeLamports) || other.priorityFeeLamports == priorityFeeLamports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inAmount,outAmount,priceImpactPct,slippageBps,expiresAt,platformFeeBps,priorityFeeLamports);

@override
String toString() {
  return 'EvmSwapQuoteSummaryDto(inAmount: $inAmount, outAmount: $outAmount, priceImpactPct: $priceImpactPct, slippageBps: $slippageBps, expiresAt: $expiresAt, platformFeeBps: $platformFeeBps, priorityFeeLamports: $priorityFeeLamports)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuoteSummaryDtoCopyWith<$Res>  {
  factory $EvmSwapQuoteSummaryDtoCopyWith(EvmSwapQuoteSummaryDto value, $Res Function(EvmSwapQuoteSummaryDto) _then) = _$EvmSwapQuoteSummaryDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? inAmount,@JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? outAmount,@JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? priceImpactPct,@JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt) int slippageBps,@JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) DateTime? expiresAt,@JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? platformFeeBps,@JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? priorityFeeLamports
});




}
/// @nodoc
class _$EvmSwapQuoteSummaryDtoCopyWithImpl<$Res>
    implements $EvmSwapQuoteSummaryDtoCopyWith<$Res> {
  _$EvmSwapQuoteSummaryDtoCopyWithImpl(this._self, this._then);

  final EvmSwapQuoteSummaryDto _self;
  final $Res Function(EvmSwapQuoteSummaryDto) _then;

/// Create a copy of EvmSwapQuoteSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inAmount = freezed,Object? outAmount = freezed,Object? priceImpactPct = freezed,Object? slippageBps = null,Object? expiresAt = freezed,Object? platformFeeBps = freezed,Object? priorityFeeLamports = freezed,}) {
  return _then(_self.copyWith(
inAmount: freezed == inAmount ? _self.inAmount : inAmount // ignore: cast_nullable_to_non_nullable
as String?,outAmount: freezed == outAmount ? _self.outAmount : outAmount // ignore: cast_nullable_to_non_nullable
as String?,priceImpactPct: freezed == priceImpactPct ? _self.priceImpactPct : priceImpactPct // ignore: cast_nullable_to_non_nullable
as String?,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,platformFeeBps: freezed == platformFeeBps ? _self.platformFeeBps : platformFeeBps // ignore: cast_nullable_to_non_nullable
as String?,priorityFeeLamports: freezed == priorityFeeLamports ? _self.priorityFeeLamports : priorityFeeLamports // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapQuoteSummaryDto].
extension EvmSwapQuoteSummaryDtoPatterns on EvmSwapQuoteSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuoteSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuoteSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuoteSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuoteSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? inAmount, @JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? outAmount, @JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? priceImpactPct, @JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt)  int slippageBps, @JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp)  DateTime? expiresAt, @JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? platformFeeBps, @JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? priorityFeeLamports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuoteSummaryDto() when $default != null:
return $default(_that.inAmount,_that.outAmount,_that.priceImpactPct,_that.slippageBps,_that.expiresAt,_that.platformFeeBps,_that.priorityFeeLamports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? inAmount, @JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? outAmount, @JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? priceImpactPct, @JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt)  int slippageBps, @JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp)  DateTime? expiresAt, @JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? platformFeeBps, @JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? priorityFeeLamports)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteSummaryDto():
return $default(_that.inAmount,_that.outAmount,_that.priceImpactPct,_that.slippageBps,_that.expiresAt,_that.platformFeeBps,_that.priorityFeeLamports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? inAmount, @JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? outAmount, @JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? priceImpactPct, @JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt)  int slippageBps, @JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp)  DateTime? expiresAt, @JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? platformFeeBps, @JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? priorityFeeLamports)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteSummaryDto() when $default != null:
return $default(_that.inAmount,_that.outAmount,_that.priceImpactPct,_that.slippageBps,_that.expiresAt,_that.platformFeeBps,_that.priorityFeeLamports);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapQuoteSummaryDto extends EvmSwapQuoteSummaryDto {
  const _EvmSwapQuoteSummaryDto({@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.inAmount, @JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.outAmount, @JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.priceImpactPct, @JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt) this.slippageBps = 0, @JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) this.expiresAt, @JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.platformFeeBps, @JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.priorityFeeLamports}): super._();
  factory _EvmSwapQuoteSummaryDto.fromJson(Map<String, dynamic> json) => _$EvmSwapQuoteSummaryDtoFromJson(json);

@override@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? inAmount;
@override@JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? outAmount;
@override@JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? priceImpactPct;
@override@JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt) final  int slippageBps;
@override@JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) final  DateTime? expiresAt;
@override@JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? platformFeeBps;
@override@JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? priorityFeeLamports;

/// Create a copy of EvmSwapQuoteSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuoteSummaryDtoCopyWith<_EvmSwapQuoteSummaryDto> get copyWith => __$EvmSwapQuoteSummaryDtoCopyWithImpl<_EvmSwapQuoteSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapQuoteSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuoteSummaryDto&&(identical(other.inAmount, inAmount) || other.inAmount == inAmount)&&(identical(other.outAmount, outAmount) || other.outAmount == outAmount)&&(identical(other.priceImpactPct, priceImpactPct) || other.priceImpactPct == priceImpactPct)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.platformFeeBps, platformFeeBps) || other.platformFeeBps == platformFeeBps)&&(identical(other.priorityFeeLamports, priorityFeeLamports) || other.priorityFeeLamports == priorityFeeLamports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inAmount,outAmount,priceImpactPct,slippageBps,expiresAt,platformFeeBps,priorityFeeLamports);

@override
String toString() {
  return 'EvmSwapQuoteSummaryDto(inAmount: $inAmount, outAmount: $outAmount, priceImpactPct: $priceImpactPct, slippageBps: $slippageBps, expiresAt: $expiresAt, platformFeeBps: $platformFeeBps, priorityFeeLamports: $priorityFeeLamports)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuoteSummaryDtoCopyWith<$Res> implements $EvmSwapQuoteSummaryDtoCopyWith<$Res> {
  factory _$EvmSwapQuoteSummaryDtoCopyWith(_EvmSwapQuoteSummaryDto value, $Res Function(_EvmSwapQuoteSummaryDto) _then) = __$EvmSwapQuoteSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'in_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? inAmount,@JsonKey(name: 'out_amount', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? outAmount,@JsonKey(name: 'price_impact_pct', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? priceImpactPct,@JsonKey(name: 'slippage_bps', readValue: _readSnakeOrCamel, fromJson: _readInt) int slippageBps,@JsonKey(name: 'expires_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) DateTime? expiresAt,@JsonKey(name: 'platform_fee_bps', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? platformFeeBps,@JsonKey(name: 'priority_fee_lamports', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? priorityFeeLamports
});




}
/// @nodoc
class __$EvmSwapQuoteSummaryDtoCopyWithImpl<$Res>
    implements _$EvmSwapQuoteSummaryDtoCopyWith<$Res> {
  __$EvmSwapQuoteSummaryDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapQuoteSummaryDto _self;
  final $Res Function(_EvmSwapQuoteSummaryDto) _then;

/// Create a copy of EvmSwapQuoteSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inAmount = freezed,Object? outAmount = freezed,Object? priceImpactPct = freezed,Object? slippageBps = null,Object? expiresAt = freezed,Object? platformFeeBps = freezed,Object? priorityFeeLamports = freezed,}) {
  return _then(_EvmSwapQuoteSummaryDto(
inAmount: freezed == inAmount ? _self.inAmount : inAmount // ignore: cast_nullable_to_non_nullable
as String?,outAmount: freezed == outAmount ? _self.outAmount : outAmount // ignore: cast_nullable_to_non_nullable
as String?,priceImpactPct: freezed == priceImpactPct ? _self.priceImpactPct : priceImpactPct // ignore: cast_nullable_to_non_nullable
as String?,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,platformFeeBps: freezed == platformFeeBps ? _self.platformFeeBps : platformFeeBps // ignore: cast_nullable_to_non_nullable
as String?,priorityFeeLamports: freezed == priorityFeeLamports ? _self.priorityFeeLamports : priorityFeeLamports // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EvmSwapSubmitResponseDto {

@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get txHash;@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get chainId;@JsonKey(fromJson: _readTransactionStatus) EvmSwapTransactionStatus get status;@JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) DateTime? get submittedAt;@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapSubmitResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapSubmitResponseDtoCopyWith<EvmSwapSubmitResponseDto> get copyWith => _$EvmSwapSubmitResponseDtoCopyWithImpl<EvmSwapSubmitResponseDto>(this as EvmSwapSubmitResponseDto, _$identity);

  /// Serializes this EvmSwapSubmitResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapSubmitResponseDto&&(identical(other.txHash, txHash) || other.txHash == txHash)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,txHash,chainId,status,submittedAt,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitResponseDto(txHash: $txHash, chainId: $chainId, status: $status, submittedAt: $submittedAt, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapSubmitResponseDtoCopyWith<$Res>  {
  factory $EvmSwapSubmitResponseDtoCopyWith(EvmSwapSubmitResponseDto value, $Res Function(EvmSwapSubmitResponseDto) _then) = _$EvmSwapSubmitResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? txHash,@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? chainId,@JsonKey(fromJson: _readTransactionStatus) EvmSwapTransactionStatus status,@JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) DateTime? submittedAt,@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$EvmSwapSubmitResponseDtoCopyWithImpl<$Res>
    implements $EvmSwapSubmitResponseDtoCopyWith<$Res> {
  _$EvmSwapSubmitResponseDtoCopyWithImpl(this._self, this._then);

  final EvmSwapSubmitResponseDto _self;
  final $Res Function(EvmSwapSubmitResponseDto) _then;

/// Create a copy of EvmSwapSubmitResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? txHash = freezed,Object? chainId = freezed,Object? status = null,Object? submittedAt = freezed,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
txHash: freezed == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String?,chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EvmSwapTransactionStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapSubmitResponseDto].
extension EvmSwapSubmitResponseDtoPatterns on EvmSwapSubmitResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapSubmitResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapSubmitResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapSubmitResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapSubmitResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? txHash, @JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readTransactionStatus)  EvmSwapTransactionStatus status, @JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp)  DateTime? submittedAt, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapSubmitResponseDto() when $default != null:
return $default(_that.txHash,_that.chainId,_that.status,_that.submittedAt,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? txHash, @JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readTransactionStatus)  EvmSwapTransactionStatus status, @JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp)  DateTime? submittedAt, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitResponseDto():
return $default(_that.txHash,_that.chainId,_that.status,_that.submittedAt,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? txHash, @JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readTransactionStatus)  EvmSwapTransactionStatus status, @JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp)  DateTime? submittedAt, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitResponseDto() when $default != null:
return $default(_that.txHash,_that.chainId,_that.status,_that.submittedAt,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapSubmitResponseDto extends EvmSwapSubmitResponseDto {
  const _EvmSwapSubmitResponseDto({@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.txHash, @JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.chainId, @JsonKey(fromJson: _readTransactionStatus) this.status = EvmSwapTransactionStatus.unspecified, @JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) this.submittedAt, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _chainSpecific = chainSpecific,super._();
  factory _EvmSwapSubmitResponseDto.fromJson(Map<String, dynamic> json) => _$EvmSwapSubmitResponseDtoFromJson(json);

@override@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? txHash;
@override@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? chainId;
@override@JsonKey(fromJson: _readTransactionStatus) final  EvmSwapTransactionStatus status;
@override@JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) final  DateTime? submittedAt;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapSubmitResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapSubmitResponseDtoCopyWith<_EvmSwapSubmitResponseDto> get copyWith => __$EvmSwapSubmitResponseDtoCopyWithImpl<_EvmSwapSubmitResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapSubmitResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapSubmitResponseDto&&(identical(other.txHash, txHash) || other.txHash == txHash)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,txHash,chainId,status,submittedAt,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitResponseDto(txHash: $txHash, chainId: $chainId, status: $status, submittedAt: $submittedAt, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapSubmitResponseDtoCopyWith<$Res> implements $EvmSwapSubmitResponseDtoCopyWith<$Res> {
  factory _$EvmSwapSubmitResponseDtoCopyWith(_EvmSwapSubmitResponseDto value, $Res Function(_EvmSwapSubmitResponseDto) _then) = __$EvmSwapSubmitResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'tx_hash', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? txHash,@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? chainId,@JsonKey(fromJson: _readTransactionStatus) EvmSwapTransactionStatus status,@JsonKey(name: 'submitted_at', readValue: _readSnakeOrCamel, fromJson: _readTimestamp, toJson: _writeTimestamp) DateTime? submittedAt,@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$EvmSwapSubmitResponseDtoCopyWithImpl<$Res>
    implements _$EvmSwapSubmitResponseDtoCopyWith<$Res> {
  __$EvmSwapSubmitResponseDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapSubmitResponseDto _self;
  final $Res Function(_EvmSwapSubmitResponseDto) _then;

/// Create a copy of EvmSwapSubmitResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? txHash = freezed,Object? chainId = freezed,Object? status = null,Object? submittedAt = freezed,Object? chainSpecific = null,}) {
  return _then(_EvmSwapSubmitResponseDto(
txHash: freezed == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String?,chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EvmSwapTransactionStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$EvmSwapQuoteResponseDto {

@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get chainId;@JsonKey(fromJson: _readAggregatorName) String get aggregator; EvmSwapQuoteSummaryDto? get quote;@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get aggregatorPayload;@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapQuoteResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuoteResponseDtoCopyWith<EvmSwapQuoteResponseDto> get copyWith => _$EvmSwapQuoteResponseDtoCopyWithImpl<EvmSwapQuoteResponseDto>(this as EvmSwapQuoteResponseDto, _$identity);

  /// Serializes this EvmSwapQuoteResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuoteResponseDto&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.quote, quote) || other.quote == quote)&&const DeepCollectionEquality().equals(other.aggregatorPayload, aggregatorPayload)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,quote,const DeepCollectionEquality().hash(aggregatorPayload),const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapQuoteResponseDto(chainId: $chainId, aggregator: $aggregator, quote: $quote, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuoteResponseDtoCopyWith<$Res>  {
  factory $EvmSwapQuoteResponseDtoCopyWith(EvmSwapQuoteResponseDto value, $Res Function(EvmSwapQuoteResponseDto) _then) = _$EvmSwapQuoteResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? chainId,@JsonKey(fromJson: _readAggregatorName) String aggregator, EvmSwapQuoteSummaryDto? quote,@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> aggregatorPayload,@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> chainSpecific
});


$EvmSwapQuoteSummaryDtoCopyWith<$Res>? get quote;

}
/// @nodoc
class _$EvmSwapQuoteResponseDtoCopyWithImpl<$Res>
    implements $EvmSwapQuoteResponseDtoCopyWith<$Res> {
  _$EvmSwapQuoteResponseDtoCopyWithImpl(this._self, this._then);

  final EvmSwapQuoteResponseDto _self;
  final $Res Function(EvmSwapQuoteResponseDto) _then;

/// Create a copy of EvmSwapQuoteResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainId = freezed,Object? aggregator = null,Object? quote = freezed,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as EvmSwapQuoteSummaryDto?,aggregatorPayload: null == aggregatorPayload ? _self.aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of EvmSwapQuoteResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuoteSummaryDtoCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $EvmSwapQuoteSummaryDtoCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvmSwapQuoteResponseDto].
extension EvmSwapQuoteResponseDtoPatterns on EvmSwapQuoteResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuoteResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuoteResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuoteResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuoteResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readAggregatorName)  String aggregator,  EvmSwapQuoteSummaryDto? quote, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuoteResponseDto() when $default != null:
return $default(_that.chainId,_that.aggregator,_that.quote,_that.aggregatorPayload,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readAggregatorName)  String aggregator,  EvmSwapQuoteSummaryDto? quote, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteResponseDto():
return $default(_that.chainId,_that.aggregator,_that.quote,_that.aggregatorPayload,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readAggregatorName)  String aggregator,  EvmSwapQuoteSummaryDto? quote, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteResponseDto() when $default != null:
return $default(_that.chainId,_that.aggregator,_that.quote,_that.aggregatorPayload,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapQuoteResponseDto extends EvmSwapQuoteResponseDto {
  const _EvmSwapQuoteResponseDto({@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.chainId, @JsonKey(fromJson: _readAggregatorName) this.aggregator = '', this.quote, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) final  Map<String, dynamic> aggregatorPayload = const <String, dynamic>{}, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _aggregatorPayload = aggregatorPayload,_chainSpecific = chainSpecific,super._();
  factory _EvmSwapQuoteResponseDto.fromJson(Map<String, dynamic> json) => _$EvmSwapQuoteResponseDtoFromJson(json);

@override@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? chainId;
@override@JsonKey(fromJson: _readAggregatorName) final  String aggregator;
@override final  EvmSwapQuoteSummaryDto? quote;
 final  Map<String, dynamic> _aggregatorPayload;
@override@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get aggregatorPayload {
  if (_aggregatorPayload is EqualUnmodifiableMapView) return _aggregatorPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aggregatorPayload);
}

 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapQuoteResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuoteResponseDtoCopyWith<_EvmSwapQuoteResponseDto> get copyWith => __$EvmSwapQuoteResponseDtoCopyWithImpl<_EvmSwapQuoteResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapQuoteResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuoteResponseDto&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.quote, quote) || other.quote == quote)&&const DeepCollectionEquality().equals(other._aggregatorPayload, _aggregatorPayload)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,quote,const DeepCollectionEquality().hash(_aggregatorPayload),const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapQuoteResponseDto(chainId: $chainId, aggregator: $aggregator, quote: $quote, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuoteResponseDtoCopyWith<$Res> implements $EvmSwapQuoteResponseDtoCopyWith<$Res> {
  factory _$EvmSwapQuoteResponseDtoCopyWith(_EvmSwapQuoteResponseDto value, $Res Function(_EvmSwapQuoteResponseDto) _then) = __$EvmSwapQuoteResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? chainId,@JsonKey(fromJson: _readAggregatorName) String aggregator, EvmSwapQuoteSummaryDto? quote,@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> aggregatorPayload,@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> chainSpecific
});


@override $EvmSwapQuoteSummaryDtoCopyWith<$Res>? get quote;

}
/// @nodoc
class __$EvmSwapQuoteResponseDtoCopyWithImpl<$Res>
    implements _$EvmSwapQuoteResponseDtoCopyWith<$Res> {
  __$EvmSwapQuoteResponseDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapQuoteResponseDto _self;
  final $Res Function(_EvmSwapQuoteResponseDto) _then;

/// Create a copy of EvmSwapQuoteResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainId = freezed,Object? aggregator = null,Object? quote = freezed,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_EvmSwapQuoteResponseDto(
chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as EvmSwapQuoteSummaryDto?,aggregatorPayload: null == aggregatorPayload ? _self._aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of EvmSwapQuoteResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuoteSummaryDtoCopyWith<$Res>? get quote {
    if (_self.quote == null) {
    return null;
  }

  return $EvmSwapQuoteSummaryDtoCopyWith<$Res>(_self.quote!, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}


/// @nodoc
mixin _$EvmSwapPayloadDto {

@JsonKey(fromJson: _readNullableString) String? get to;@JsonKey(fromJson: _readNullableString) String? get data;@JsonKey(fromJson: _readNullableString) String? get value;@JsonKey(name: 'from', fromJson: _readNullableString) String? get fromAddress;@JsonKey(fromJson: _readNullableString) String? get spender;@JsonKey(fromJson: _readNullableString) String? get gasLimit;@JsonKey(fromJson: _readNullableString) String? get gasPriceWei;@JsonKey(fromJson: _readNullableString) String? get unsignedTx;@JsonKey(fromJson: _readNullableString) String? get unsignedTxEncoding;@JsonKey(fromJson: _readNullableString) String? get nonce;@JsonKey(fromJson: _readNullableString) String? get txType;@JsonKey(fromJson: _readNullableString) String? get chainId;
/// Create a copy of EvmSwapPayloadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapPayloadDtoCopyWith<EvmSwapPayloadDto> get copyWith => _$EvmSwapPayloadDtoCopyWithImpl<EvmSwapPayloadDto>(this as EvmSwapPayloadDto, _$identity);

  /// Serializes this EvmSwapPayloadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapPayloadDto&&(identical(other.to, to) || other.to == to)&&(identical(other.data, data) || other.data == data)&&(identical(other.value, value) || other.value == value)&&(identical(other.fromAddress, fromAddress) || other.fromAddress == fromAddress)&&(identical(other.spender, spender) || other.spender == spender)&&(identical(other.gasLimit, gasLimit) || other.gasLimit == gasLimit)&&(identical(other.gasPriceWei, gasPriceWei) || other.gasPriceWei == gasPriceWei)&&(identical(other.unsignedTx, unsignedTx) || other.unsignedTx == unsignedTx)&&(identical(other.unsignedTxEncoding, unsignedTxEncoding) || other.unsignedTxEncoding == unsignedTxEncoding)&&(identical(other.nonce, nonce) || other.nonce == nonce)&&(identical(other.txType, txType) || other.txType == txType)&&(identical(other.chainId, chainId) || other.chainId == chainId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,to,data,value,fromAddress,spender,gasLimit,gasPriceWei,unsignedTx,unsignedTxEncoding,nonce,txType,chainId);

@override
String toString() {
  return 'EvmSwapPayloadDto(to: $to, data: $data, value: $value, fromAddress: $fromAddress, spender: $spender, gasLimit: $gasLimit, gasPriceWei: $gasPriceWei, unsignedTx: $unsignedTx, unsignedTxEncoding: $unsignedTxEncoding, nonce: $nonce, txType: $txType, chainId: $chainId)';
}


}

/// @nodoc
abstract mixin class $EvmSwapPayloadDtoCopyWith<$Res>  {
  factory $EvmSwapPayloadDtoCopyWith(EvmSwapPayloadDto value, $Res Function(EvmSwapPayloadDto) _then) = _$EvmSwapPayloadDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _readNullableString) String? to,@JsonKey(fromJson: _readNullableString) String? data,@JsonKey(fromJson: _readNullableString) String? value,@JsonKey(name: 'from', fromJson: _readNullableString) String? fromAddress,@JsonKey(fromJson: _readNullableString) String? spender,@JsonKey(fromJson: _readNullableString) String? gasLimit,@JsonKey(fromJson: _readNullableString) String? gasPriceWei,@JsonKey(fromJson: _readNullableString) String? unsignedTx,@JsonKey(fromJson: _readNullableString) String? unsignedTxEncoding,@JsonKey(fromJson: _readNullableString) String? nonce,@JsonKey(fromJson: _readNullableString) String? txType,@JsonKey(fromJson: _readNullableString) String? chainId
});




}
/// @nodoc
class _$EvmSwapPayloadDtoCopyWithImpl<$Res>
    implements $EvmSwapPayloadDtoCopyWith<$Res> {
  _$EvmSwapPayloadDtoCopyWithImpl(this._self, this._then);

  final EvmSwapPayloadDto _self;
  final $Res Function(EvmSwapPayloadDto) _then;

/// Create a copy of EvmSwapPayloadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? to = freezed,Object? data = freezed,Object? value = freezed,Object? fromAddress = freezed,Object? spender = freezed,Object? gasLimit = freezed,Object? gasPriceWei = freezed,Object? unsignedTx = freezed,Object? unsignedTxEncoding = freezed,Object? nonce = freezed,Object? txType = freezed,Object? chainId = freezed,}) {
  return _then(_self.copyWith(
to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,fromAddress: freezed == fromAddress ? _self.fromAddress : fromAddress // ignore: cast_nullable_to_non_nullable
as String?,spender: freezed == spender ? _self.spender : spender // ignore: cast_nullable_to_non_nullable
as String?,gasLimit: freezed == gasLimit ? _self.gasLimit : gasLimit // ignore: cast_nullable_to_non_nullable
as String?,gasPriceWei: freezed == gasPriceWei ? _self.gasPriceWei : gasPriceWei // ignore: cast_nullable_to_non_nullable
as String?,unsignedTx: freezed == unsignedTx ? _self.unsignedTx : unsignedTx // ignore: cast_nullable_to_non_nullable
as String?,unsignedTxEncoding: freezed == unsignedTxEncoding ? _self.unsignedTxEncoding : unsignedTxEncoding // ignore: cast_nullable_to_non_nullable
as String?,nonce: freezed == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String?,txType: freezed == txType ? _self.txType : txType // ignore: cast_nullable_to_non_nullable
as String?,chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapPayloadDto].
extension EvmSwapPayloadDtoPatterns on EvmSwapPayloadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapPayloadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapPayloadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapPayloadDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapPayloadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapPayloadDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapPayloadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _readNullableString)  String? to, @JsonKey(fromJson: _readNullableString)  String? data, @JsonKey(fromJson: _readNullableString)  String? value, @JsonKey(name: 'from', fromJson: _readNullableString)  String? fromAddress, @JsonKey(fromJson: _readNullableString)  String? spender, @JsonKey(fromJson: _readNullableString)  String? gasLimit, @JsonKey(fromJson: _readNullableString)  String? gasPriceWei, @JsonKey(fromJson: _readNullableString)  String? unsignedTx, @JsonKey(fromJson: _readNullableString)  String? unsignedTxEncoding, @JsonKey(fromJson: _readNullableString)  String? nonce, @JsonKey(fromJson: _readNullableString)  String? txType, @JsonKey(fromJson: _readNullableString)  String? chainId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapPayloadDto() when $default != null:
return $default(_that.to,_that.data,_that.value,_that.fromAddress,_that.spender,_that.gasLimit,_that.gasPriceWei,_that.unsignedTx,_that.unsignedTxEncoding,_that.nonce,_that.txType,_that.chainId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _readNullableString)  String? to, @JsonKey(fromJson: _readNullableString)  String? data, @JsonKey(fromJson: _readNullableString)  String? value, @JsonKey(name: 'from', fromJson: _readNullableString)  String? fromAddress, @JsonKey(fromJson: _readNullableString)  String? spender, @JsonKey(fromJson: _readNullableString)  String? gasLimit, @JsonKey(fromJson: _readNullableString)  String? gasPriceWei, @JsonKey(fromJson: _readNullableString)  String? unsignedTx, @JsonKey(fromJson: _readNullableString)  String? unsignedTxEncoding, @JsonKey(fromJson: _readNullableString)  String? nonce, @JsonKey(fromJson: _readNullableString)  String? txType, @JsonKey(fromJson: _readNullableString)  String? chainId)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapPayloadDto():
return $default(_that.to,_that.data,_that.value,_that.fromAddress,_that.spender,_that.gasLimit,_that.gasPriceWei,_that.unsignedTx,_that.unsignedTxEncoding,_that.nonce,_that.txType,_that.chainId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _readNullableString)  String? to, @JsonKey(fromJson: _readNullableString)  String? data, @JsonKey(fromJson: _readNullableString)  String? value, @JsonKey(name: 'from', fromJson: _readNullableString)  String? fromAddress, @JsonKey(fromJson: _readNullableString)  String? spender, @JsonKey(fromJson: _readNullableString)  String? gasLimit, @JsonKey(fromJson: _readNullableString)  String? gasPriceWei, @JsonKey(fromJson: _readNullableString)  String? unsignedTx, @JsonKey(fromJson: _readNullableString)  String? unsignedTxEncoding, @JsonKey(fromJson: _readNullableString)  String? nonce, @JsonKey(fromJson: _readNullableString)  String? txType, @JsonKey(fromJson: _readNullableString)  String? chainId)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapPayloadDto() when $default != null:
return $default(_that.to,_that.data,_that.value,_that.fromAddress,_that.spender,_that.gasLimit,_that.gasPriceWei,_that.unsignedTx,_that.unsignedTxEncoding,_that.nonce,_that.txType,_that.chainId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapPayloadDto extends EvmSwapPayloadDto {
  const _EvmSwapPayloadDto({@JsonKey(fromJson: _readNullableString) this.to, @JsonKey(fromJson: _readNullableString) this.data, @JsonKey(fromJson: _readNullableString) this.value, @JsonKey(name: 'from', fromJson: _readNullableString) this.fromAddress, @JsonKey(fromJson: _readNullableString) this.spender, @JsonKey(fromJson: _readNullableString) this.gasLimit, @JsonKey(fromJson: _readNullableString) this.gasPriceWei, @JsonKey(fromJson: _readNullableString) this.unsignedTx, @JsonKey(fromJson: _readNullableString) this.unsignedTxEncoding, @JsonKey(fromJson: _readNullableString) this.nonce, @JsonKey(fromJson: _readNullableString) this.txType, @JsonKey(fromJson: _readNullableString) this.chainId}): super._();
  factory _EvmSwapPayloadDto.fromJson(Map<String, dynamic> json) => _$EvmSwapPayloadDtoFromJson(json);

@override@JsonKey(fromJson: _readNullableString) final  String? to;
@override@JsonKey(fromJson: _readNullableString) final  String? data;
@override@JsonKey(fromJson: _readNullableString) final  String? value;
@override@JsonKey(name: 'from', fromJson: _readNullableString) final  String? fromAddress;
@override@JsonKey(fromJson: _readNullableString) final  String? spender;
@override@JsonKey(fromJson: _readNullableString) final  String? gasLimit;
@override@JsonKey(fromJson: _readNullableString) final  String? gasPriceWei;
@override@JsonKey(fromJson: _readNullableString) final  String? unsignedTx;
@override@JsonKey(fromJson: _readNullableString) final  String? unsignedTxEncoding;
@override@JsonKey(fromJson: _readNullableString) final  String? nonce;
@override@JsonKey(fromJson: _readNullableString) final  String? txType;
@override@JsonKey(fromJson: _readNullableString) final  String? chainId;

/// Create a copy of EvmSwapPayloadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapPayloadDtoCopyWith<_EvmSwapPayloadDto> get copyWith => __$EvmSwapPayloadDtoCopyWithImpl<_EvmSwapPayloadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapPayloadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapPayloadDto&&(identical(other.to, to) || other.to == to)&&(identical(other.data, data) || other.data == data)&&(identical(other.value, value) || other.value == value)&&(identical(other.fromAddress, fromAddress) || other.fromAddress == fromAddress)&&(identical(other.spender, spender) || other.spender == spender)&&(identical(other.gasLimit, gasLimit) || other.gasLimit == gasLimit)&&(identical(other.gasPriceWei, gasPriceWei) || other.gasPriceWei == gasPriceWei)&&(identical(other.unsignedTx, unsignedTx) || other.unsignedTx == unsignedTx)&&(identical(other.unsignedTxEncoding, unsignedTxEncoding) || other.unsignedTxEncoding == unsignedTxEncoding)&&(identical(other.nonce, nonce) || other.nonce == nonce)&&(identical(other.txType, txType) || other.txType == txType)&&(identical(other.chainId, chainId) || other.chainId == chainId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,to,data,value,fromAddress,spender,gasLimit,gasPriceWei,unsignedTx,unsignedTxEncoding,nonce,txType,chainId);

@override
String toString() {
  return 'EvmSwapPayloadDto(to: $to, data: $data, value: $value, fromAddress: $fromAddress, spender: $spender, gasLimit: $gasLimit, gasPriceWei: $gasPriceWei, unsignedTx: $unsignedTx, unsignedTxEncoding: $unsignedTxEncoding, nonce: $nonce, txType: $txType, chainId: $chainId)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapPayloadDtoCopyWith<$Res> implements $EvmSwapPayloadDtoCopyWith<$Res> {
  factory _$EvmSwapPayloadDtoCopyWith(_EvmSwapPayloadDto value, $Res Function(_EvmSwapPayloadDto) _then) = __$EvmSwapPayloadDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _readNullableString) String? to,@JsonKey(fromJson: _readNullableString) String? data,@JsonKey(fromJson: _readNullableString) String? value,@JsonKey(name: 'from', fromJson: _readNullableString) String? fromAddress,@JsonKey(fromJson: _readNullableString) String? spender,@JsonKey(fromJson: _readNullableString) String? gasLimit,@JsonKey(fromJson: _readNullableString) String? gasPriceWei,@JsonKey(fromJson: _readNullableString) String? unsignedTx,@JsonKey(fromJson: _readNullableString) String? unsignedTxEncoding,@JsonKey(fromJson: _readNullableString) String? nonce,@JsonKey(fromJson: _readNullableString) String? txType,@JsonKey(fromJson: _readNullableString) String? chainId
});




}
/// @nodoc
class __$EvmSwapPayloadDtoCopyWithImpl<$Res>
    implements _$EvmSwapPayloadDtoCopyWith<$Res> {
  __$EvmSwapPayloadDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapPayloadDto _self;
  final $Res Function(_EvmSwapPayloadDto) _then;

/// Create a copy of EvmSwapPayloadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? to = freezed,Object? data = freezed,Object? value = freezed,Object? fromAddress = freezed,Object? spender = freezed,Object? gasLimit = freezed,Object? gasPriceWei = freezed,Object? unsignedTx = freezed,Object? unsignedTxEncoding = freezed,Object? nonce = freezed,Object? txType = freezed,Object? chainId = freezed,}) {
  return _then(_EvmSwapPayloadDto(
to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,fromAddress: freezed == fromAddress ? _self.fromAddress : fromAddress // ignore: cast_nullable_to_non_nullable
as String?,spender: freezed == spender ? _self.spender : spender // ignore: cast_nullable_to_non_nullable
as String?,gasLimit: freezed == gasLimit ? _self.gasLimit : gasLimit // ignore: cast_nullable_to_non_nullable
as String?,gasPriceWei: freezed == gasPriceWei ? _self.gasPriceWei : gasPriceWei // ignore: cast_nullable_to_non_nullable
as String?,unsignedTx: freezed == unsignedTx ? _self.unsignedTx : unsignedTx // ignore: cast_nullable_to_non_nullable
as String?,unsignedTxEncoding: freezed == unsignedTxEncoding ? _self.unsignedTxEncoding : unsignedTxEncoding // ignore: cast_nullable_to_non_nullable
as String?,nonce: freezed == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String?,txType: freezed == txType ? _self.txType : txType // ignore: cast_nullable_to_non_nullable
as String?,chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$EvmSwapBuildResponseDto {

@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? get chainId;@JsonKey(fromJson: _readAggregatorName) String get aggregator;@JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get evmPayload;@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get aggregatorPayload;@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapBuildResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapBuildResponseDtoCopyWith<EvmSwapBuildResponseDto> get copyWith => _$EvmSwapBuildResponseDtoCopyWithImpl<EvmSwapBuildResponseDto>(this as EvmSwapBuildResponseDto, _$identity);

  /// Serializes this EvmSwapBuildResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapBuildResponseDto&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&const DeepCollectionEquality().equals(other.evmPayload, evmPayload)&&const DeepCollectionEquality().equals(other.aggregatorPayload, aggregatorPayload)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,const DeepCollectionEquality().hash(evmPayload),const DeepCollectionEquality().hash(aggregatorPayload),const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapBuildResponseDto(chainId: $chainId, aggregator: $aggregator, evmPayload: $evmPayload, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapBuildResponseDtoCopyWith<$Res>  {
  factory $EvmSwapBuildResponseDtoCopyWith(EvmSwapBuildResponseDto value, $Res Function(EvmSwapBuildResponseDto) _then) = _$EvmSwapBuildResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? chainId,@JsonKey(fromJson: _readAggregatorName) String aggregator,@JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> evmPayload,@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> aggregatorPayload,@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$EvmSwapBuildResponseDtoCopyWithImpl<$Res>
    implements $EvmSwapBuildResponseDtoCopyWith<$Res> {
  _$EvmSwapBuildResponseDtoCopyWithImpl(this._self, this._then);

  final EvmSwapBuildResponseDto _self;
  final $Res Function(EvmSwapBuildResponseDto) _then;

/// Create a copy of EvmSwapBuildResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainId = freezed,Object? aggregator = null,Object? evmPayload = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,evmPayload: null == evmPayload ? _self.evmPayload : evmPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,aggregatorPayload: null == aggregatorPayload ? _self.aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapBuildResponseDto].
extension EvmSwapBuildResponseDtoPatterns on EvmSwapBuildResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapBuildResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapBuildResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapBuildResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapBuildResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readAggregatorName)  String aggregator, @JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> evmPayload, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapBuildResponseDto() when $default != null:
return $default(_that.chainId,_that.aggregator,_that.evmPayload,_that.aggregatorPayload,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readAggregatorName)  String aggregator, @JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> evmPayload, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildResponseDto():
return $default(_that.chainId,_that.aggregator,_that.evmPayload,_that.aggregatorPayload,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString)  String? chainId, @JsonKey(fromJson: _readAggregatorName)  String aggregator, @JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> evmPayload, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> aggregatorPayload, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap)  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildResponseDto() when $default != null:
return $default(_that.chainId,_that.aggregator,_that.evmPayload,_that.aggregatorPayload,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvmSwapBuildResponseDto extends EvmSwapBuildResponseDto {
  const _EvmSwapBuildResponseDto({@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) this.chainId, @JsonKey(fromJson: _readAggregatorName) this.aggregator = '', @JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) final  Map<String, dynamic> evmPayload = const <String, dynamic>{}, @JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) final  Map<String, dynamic> aggregatorPayload = const <String, dynamic>{}, @JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _evmPayload = evmPayload,_aggregatorPayload = aggregatorPayload,_chainSpecific = chainSpecific,super._();
  factory _EvmSwapBuildResponseDto.fromJson(Map<String, dynamic> json) => _$EvmSwapBuildResponseDtoFromJson(json);

@override@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) final  String? chainId;
@override@JsonKey(fromJson: _readAggregatorName) final  String aggregator;
 final  Map<String, dynamic> _evmPayload;
@override@JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get evmPayload {
  if (_evmPayload is EqualUnmodifiableMapView) return _evmPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_evmPayload);
}

 final  Map<String, dynamic> _aggregatorPayload;
@override@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get aggregatorPayload {
  if (_aggregatorPayload is EqualUnmodifiableMapView) return _aggregatorPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aggregatorPayload);
}

 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapBuildResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapBuildResponseDtoCopyWith<_EvmSwapBuildResponseDto> get copyWith => __$EvmSwapBuildResponseDtoCopyWithImpl<_EvmSwapBuildResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvmSwapBuildResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapBuildResponseDto&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&const DeepCollectionEquality().equals(other._evmPayload, _evmPayload)&&const DeepCollectionEquality().equals(other._aggregatorPayload, _aggregatorPayload)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,const DeepCollectionEquality().hash(_evmPayload),const DeepCollectionEquality().hash(_aggregatorPayload),const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapBuildResponseDto(chainId: $chainId, aggregator: $aggregator, evmPayload: $evmPayload, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapBuildResponseDtoCopyWith<$Res> implements $EvmSwapBuildResponseDtoCopyWith<$Res> {
  factory _$EvmSwapBuildResponseDtoCopyWith(_EvmSwapBuildResponseDto value, $Res Function(_EvmSwapBuildResponseDto) _then) = __$EvmSwapBuildResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'chain_id', readValue: _readSnakeOrCamel, fromJson: _readNullableString) String? chainId,@JsonKey(fromJson: _readAggregatorName) String aggregator,@JsonKey(name: 'evm_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> evmPayload,@JsonKey(name: 'aggregator_payload', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> aggregatorPayload,@JsonKey(name: 'chain_specific', readValue: _readSnakeOrCamel, fromJson: _readJsonMap) Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$EvmSwapBuildResponseDtoCopyWithImpl<$Res>
    implements _$EvmSwapBuildResponseDtoCopyWith<$Res> {
  __$EvmSwapBuildResponseDtoCopyWithImpl(this._self, this._then);

  final _EvmSwapBuildResponseDto _self;
  final $Res Function(_EvmSwapBuildResponseDto) _then;

/// Create a copy of EvmSwapBuildResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainId = freezed,Object? aggregator = null,Object? evmPayload = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_EvmSwapBuildResponseDto(
chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,evmPayload: null == evmPayload ? _self._evmPayload : evmPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,aggregatorPayload: null == aggregatorPayload ? _self._aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
