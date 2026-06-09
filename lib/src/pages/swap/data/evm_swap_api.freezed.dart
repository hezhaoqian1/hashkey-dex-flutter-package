// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_swap_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EvmSwapQuoteRequest {

 String get chainKey; String get wallet; String get inputMint; String get outputMint; String get amount; int get slippageBps; bool get onlyDirectRoutes;
/// Create a copy of EvmSwapQuoteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuoteRequestCopyWith<EvmSwapQuoteRequest> get copyWith => _$EvmSwapQuoteRequestCopyWithImpl<EvmSwapQuoteRequest>(this as EvmSwapQuoteRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuoteRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inputMint, inputMint) || other.inputMint == inputMint)&&(identical(other.outputMint, outputMint) || other.outputMint == outputMint)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.onlyDirectRoutes, onlyDirectRoutes) || other.onlyDirectRoutes == onlyDirectRoutes));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,wallet,inputMint,outputMint,amount,slippageBps,onlyDirectRoutes);

@override
String toString() {
  return 'EvmSwapQuoteRequest(chainKey: $chainKey, wallet: $wallet, inputMint: $inputMint, outputMint: $outputMint, amount: $amount, slippageBps: $slippageBps, onlyDirectRoutes: $onlyDirectRoutes)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuoteRequestCopyWith<$Res>  {
  factory $EvmSwapQuoteRequestCopyWith(EvmSwapQuoteRequest value, $Res Function(EvmSwapQuoteRequest) _then) = _$EvmSwapQuoteRequestCopyWithImpl;
@useResult
$Res call({
 String chainKey, String wallet, String inputMint, String outputMint, String amount, int slippageBps, bool onlyDirectRoutes
});




}
/// @nodoc
class _$EvmSwapQuoteRequestCopyWithImpl<$Res>
    implements $EvmSwapQuoteRequestCopyWith<$Res> {
  _$EvmSwapQuoteRequestCopyWithImpl(this._self, this._then);

  final EvmSwapQuoteRequest _self;
  final $Res Function(EvmSwapQuoteRequest) _then;

/// Create a copy of EvmSwapQuoteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainKey = null,Object? wallet = null,Object? inputMint = null,Object? outputMint = null,Object? amount = null,Object? slippageBps = null,Object? onlyDirectRoutes = null,}) {
  return _then(_self.copyWith(
chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as String,inputMint: null == inputMint ? _self.inputMint : inputMint // ignore: cast_nullable_to_non_nullable
as String,outputMint: null == outputMint ? _self.outputMint : outputMint // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,onlyDirectRoutes: null == onlyDirectRoutes ? _self.onlyDirectRoutes : onlyDirectRoutes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapQuoteRequest].
extension EvmSwapQuoteRequestPatterns on EvmSwapQuoteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuoteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuoteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuoteRequest value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuoteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chainKey,  String wallet,  String inputMint,  String outputMint,  String amount,  int slippageBps,  bool onlyDirectRoutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuoteRequest() when $default != null:
return $default(_that.chainKey,_that.wallet,_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chainKey,  String wallet,  String inputMint,  String outputMint,  String amount,  int slippageBps,  bool onlyDirectRoutes)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteRequest():
return $default(_that.chainKey,_that.wallet,_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chainKey,  String wallet,  String inputMint,  String outputMint,  String amount,  int slippageBps,  bool onlyDirectRoutes)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteRequest() when $default != null:
return $default(_that.chainKey,_that.wallet,_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapQuoteRequest implements EvmSwapQuoteRequest {
  const _EvmSwapQuoteRequest({required this.chainKey, required this.wallet, required this.inputMint, required this.outputMint, required this.amount, required this.slippageBps, this.onlyDirectRoutes = true});


@override final  String chainKey;
@override final  String wallet;
@override final  String inputMint;
@override final  String outputMint;
@override final  String amount;
@override final  int slippageBps;
@override@JsonKey() final  bool onlyDirectRoutes;

/// Create a copy of EvmSwapQuoteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuoteRequestCopyWith<_EvmSwapQuoteRequest> get copyWith => __$EvmSwapQuoteRequestCopyWithImpl<_EvmSwapQuoteRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuoteRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inputMint, inputMint) || other.inputMint == inputMint)&&(identical(other.outputMint, outputMint) || other.outputMint == outputMint)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.onlyDirectRoutes, onlyDirectRoutes) || other.onlyDirectRoutes == onlyDirectRoutes));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,wallet,inputMint,outputMint,amount,slippageBps,onlyDirectRoutes);

@override
String toString() {
  return 'EvmSwapQuoteRequest(chainKey: $chainKey, wallet: $wallet, inputMint: $inputMint, outputMint: $outputMint, amount: $amount, slippageBps: $slippageBps, onlyDirectRoutes: $onlyDirectRoutes)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuoteRequestCopyWith<$Res> implements $EvmSwapQuoteRequestCopyWith<$Res> {
  factory _$EvmSwapQuoteRequestCopyWith(_EvmSwapQuoteRequest value, $Res Function(_EvmSwapQuoteRequest) _then) = __$EvmSwapQuoteRequestCopyWithImpl;
@override @useResult
$Res call({
 String chainKey, String wallet, String inputMint, String outputMint, String amount, int slippageBps, bool onlyDirectRoutes
});




}
/// @nodoc
class __$EvmSwapQuoteRequestCopyWithImpl<$Res>
    implements _$EvmSwapQuoteRequestCopyWith<$Res> {
  __$EvmSwapQuoteRequestCopyWithImpl(this._self, this._then);

  final _EvmSwapQuoteRequest _self;
  final $Res Function(_EvmSwapQuoteRequest) _then;

/// Create a copy of EvmSwapQuoteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainKey = null,Object? wallet = null,Object? inputMint = null,Object? outputMint = null,Object? amount = null,Object? slippageBps = null,Object? onlyDirectRoutes = null,}) {
  return _then(_EvmSwapQuoteRequest(
chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as String,inputMint: null == inputMint ? _self.inputMint : inputMint // ignore: cast_nullable_to_non_nullable
as String,outputMint: null == outputMint ? _self.outputMint : outputMint // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,onlyDirectRoutes: null == onlyDirectRoutes ? _self.onlyDirectRoutes : onlyDirectRoutes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EvmSwapBuildRequest {

 String get chainKey; String get userPublicKey; Map<String, dynamic> get aggregatorPayload; Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapBuildRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapBuildRequestCopyWith<EvmSwapBuildRequest> get copyWith => _$EvmSwapBuildRequestCopyWithImpl<EvmSwapBuildRequest>(this as EvmSwapBuildRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapBuildRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.userPublicKey, userPublicKey) || other.userPublicKey == userPublicKey)&&const DeepCollectionEquality().equals(other.aggregatorPayload, aggregatorPayload)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,userPublicKey,const DeepCollectionEquality().hash(aggregatorPayload),const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapBuildRequest(chainKey: $chainKey, userPublicKey: $userPublicKey, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapBuildRequestCopyWith<$Res>  {
  factory $EvmSwapBuildRequestCopyWith(EvmSwapBuildRequest value, $Res Function(EvmSwapBuildRequest) _then) = _$EvmSwapBuildRequestCopyWithImpl;
@useResult
$Res call({
 String chainKey, String userPublicKey, Map<String, dynamic> aggregatorPayload, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$EvmSwapBuildRequestCopyWithImpl<$Res>
    implements $EvmSwapBuildRequestCopyWith<$Res> {
  _$EvmSwapBuildRequestCopyWithImpl(this._self, this._then);

  final EvmSwapBuildRequest _self;
  final $Res Function(EvmSwapBuildRequest) _then;

/// Create a copy of EvmSwapBuildRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainKey = null,Object? userPublicKey = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,userPublicKey: null == userPublicKey ? _self.userPublicKey : userPublicKey // ignore: cast_nullable_to_non_nullable
as String,aggregatorPayload: null == aggregatorPayload ? _self.aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapBuildRequest].
extension EvmSwapBuildRequestPatterns on EvmSwapBuildRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapBuildRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapBuildRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapBuildRequest value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapBuildRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chainKey,  String userPublicKey,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapBuildRequest() when $default != null:
return $default(_that.chainKey,_that.userPublicKey,_that.aggregatorPayload,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chainKey,  String userPublicKey,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildRequest():
return $default(_that.chainKey,_that.userPublicKey,_that.aggregatorPayload,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chainKey,  String userPublicKey,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildRequest() when $default != null:
return $default(_that.chainKey,_that.userPublicKey,_that.aggregatorPayload,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapBuildRequest implements EvmSwapBuildRequest {
  const _EvmSwapBuildRequest({required this.chainKey, required this.userPublicKey, required final  Map<String, dynamic> aggregatorPayload, required final  Map<String, dynamic> chainSpecific}): _aggregatorPayload = aggregatorPayload,_chainSpecific = chainSpecific;


@override final  String chainKey;
@override final  String userPublicKey;
 final  Map<String, dynamic> _aggregatorPayload;
@override Map<String, dynamic> get aggregatorPayload {
  if (_aggregatorPayload is EqualUnmodifiableMapView) return _aggregatorPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aggregatorPayload);
}

 final  Map<String, dynamic> _chainSpecific;
@override Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapBuildRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapBuildRequestCopyWith<_EvmSwapBuildRequest> get copyWith => __$EvmSwapBuildRequestCopyWithImpl<_EvmSwapBuildRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapBuildRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.userPublicKey, userPublicKey) || other.userPublicKey == userPublicKey)&&const DeepCollectionEquality().equals(other._aggregatorPayload, _aggregatorPayload)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,userPublicKey,const DeepCollectionEquality().hash(_aggregatorPayload),const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapBuildRequest(chainKey: $chainKey, userPublicKey: $userPublicKey, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapBuildRequestCopyWith<$Res> implements $EvmSwapBuildRequestCopyWith<$Res> {
  factory _$EvmSwapBuildRequestCopyWith(_EvmSwapBuildRequest value, $Res Function(_EvmSwapBuildRequest) _then) = __$EvmSwapBuildRequestCopyWithImpl;
@override @useResult
$Res call({
 String chainKey, String userPublicKey, Map<String, dynamic> aggregatorPayload, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$EvmSwapBuildRequestCopyWithImpl<$Res>
    implements _$EvmSwapBuildRequestCopyWith<$Res> {
  __$EvmSwapBuildRequestCopyWithImpl(this._self, this._then);

  final _EvmSwapBuildRequest _self;
  final $Res Function(_EvmSwapBuildRequest) _then;

/// Create a copy of EvmSwapBuildRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainKey = null,Object? userPublicKey = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_EvmSwapBuildRequest(
chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,userPublicKey: null == userPublicKey ? _self.userPublicKey : userPublicKey // ignore: cast_nullable_to_non_nullable
as String,aggregatorPayload: null == aggregatorPayload ? _self._aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$EvmSwapSubmitRequest {

 String get chainKey; String get signedTransaction; String? get txHash; Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapSubmitRequestCopyWith<EvmSwapSubmitRequest> get copyWith => _$EvmSwapSubmitRequestCopyWithImpl<EvmSwapSubmitRequest>(this as EvmSwapSubmitRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapSubmitRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.txHash, txHash) || other.txHash == txHash)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,signedTransaction,txHash,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitRequest(chainKey: $chainKey, signedTransaction: $signedTransaction, txHash: $txHash, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapSubmitRequestCopyWith<$Res>  {
  factory $EvmSwapSubmitRequestCopyWith(EvmSwapSubmitRequest value, $Res Function(EvmSwapSubmitRequest) _then) = _$EvmSwapSubmitRequestCopyWithImpl;
@useResult
$Res call({
 String chainKey, String signedTransaction, String? txHash, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$EvmSwapSubmitRequestCopyWithImpl<$Res>
    implements $EvmSwapSubmitRequestCopyWith<$Res> {
  _$EvmSwapSubmitRequestCopyWithImpl(this._self, this._then);

  final EvmSwapSubmitRequest _self;
  final $Res Function(EvmSwapSubmitRequest) _then;

/// Create a copy of EvmSwapSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainKey = null,Object? signedTransaction = null,Object? txHash = freezed,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,txHash: freezed == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String?,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapSubmitRequest].
extension EvmSwapSubmitRequestPatterns on EvmSwapSubmitRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapSubmitRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapSubmitRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapSubmitRequest value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapSubmitRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chainKey,  String signedTransaction,  String? txHash,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapSubmitRequest() when $default != null:
return $default(_that.chainKey,_that.signedTransaction,_that.txHash,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chainKey,  String signedTransaction,  String? txHash,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitRequest():
return $default(_that.chainKey,_that.signedTransaction,_that.txHash,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chainKey,  String signedTransaction,  String? txHash,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitRequest() when $default != null:
return $default(_that.chainKey,_that.signedTransaction,_that.txHash,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapSubmitRequest implements EvmSwapSubmitRequest {
  const _EvmSwapSubmitRequest({required this.chainKey, required this.signedTransaction, this.txHash, final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _chainSpecific = chainSpecific;


@override final  String chainKey;
@override final  String signedTransaction;
@override final  String? txHash;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey() Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapSubmitRequestCopyWith<_EvmSwapSubmitRequest> get copyWith => __$EvmSwapSubmitRequestCopyWithImpl<_EvmSwapSubmitRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapSubmitRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.txHash, txHash) || other.txHash == txHash)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,signedTransaction,txHash,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitRequest(chainKey: $chainKey, signedTransaction: $signedTransaction, txHash: $txHash, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapSubmitRequestCopyWith<$Res> implements $EvmSwapSubmitRequestCopyWith<$Res> {
  factory _$EvmSwapSubmitRequestCopyWith(_EvmSwapSubmitRequest value, $Res Function(_EvmSwapSubmitRequest) _then) = __$EvmSwapSubmitRequestCopyWithImpl;
@override @useResult
$Res call({
 String chainKey, String signedTransaction, String? txHash, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$EvmSwapSubmitRequestCopyWithImpl<$Res>
    implements _$EvmSwapSubmitRequestCopyWith<$Res> {
  __$EvmSwapSubmitRequestCopyWithImpl(this._self, this._then);

  final _EvmSwapSubmitRequest _self;
  final $Res Function(_EvmSwapSubmitRequest) _then;

/// Create a copy of EvmSwapSubmitRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainKey = null,Object? signedTransaction = null,Object? txHash = freezed,Object? chainSpecific = null,}) {
  return _then(_EvmSwapSubmitRequest(
chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,txHash: freezed == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String?,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$EvmSwapQuoteSummary {

 String get inAmount; String get outAmount; int get slippageBps; String? get priceImpactPct; String? get platformFeeBps; String? get priorityFeeLamports; DateTime? get expiresAt;
/// Create a copy of EvmSwapQuoteSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuoteSummaryCopyWith<EvmSwapQuoteSummary> get copyWith => _$EvmSwapQuoteSummaryCopyWithImpl<EvmSwapQuoteSummary>(this as EvmSwapQuoteSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuoteSummary&&(identical(other.inAmount, inAmount) || other.inAmount == inAmount)&&(identical(other.outAmount, outAmount) || other.outAmount == outAmount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.priceImpactPct, priceImpactPct) || other.priceImpactPct == priceImpactPct)&&(identical(other.platformFeeBps, platformFeeBps) || other.platformFeeBps == platformFeeBps)&&(identical(other.priorityFeeLamports, priorityFeeLamports) || other.priorityFeeLamports == priorityFeeLamports)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,inAmount,outAmount,slippageBps,priceImpactPct,platformFeeBps,priorityFeeLamports,expiresAt);

@override
String toString() {
  return 'EvmSwapQuoteSummary(inAmount: $inAmount, outAmount: $outAmount, slippageBps: $slippageBps, priceImpactPct: $priceImpactPct, platformFeeBps: $platformFeeBps, priorityFeeLamports: $priorityFeeLamports, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuoteSummaryCopyWith<$Res>  {
  factory $EvmSwapQuoteSummaryCopyWith(EvmSwapQuoteSummary value, $Res Function(EvmSwapQuoteSummary) _then) = _$EvmSwapQuoteSummaryCopyWithImpl;
@useResult
$Res call({
 String inAmount, String outAmount, int slippageBps, String? priceImpactPct, String? platformFeeBps, String? priorityFeeLamports, DateTime? expiresAt
});




}
/// @nodoc
class _$EvmSwapQuoteSummaryCopyWithImpl<$Res>
    implements $EvmSwapQuoteSummaryCopyWith<$Res> {
  _$EvmSwapQuoteSummaryCopyWithImpl(this._self, this._then);

  final EvmSwapQuoteSummary _self;
  final $Res Function(EvmSwapQuoteSummary) _then;

/// Create a copy of EvmSwapQuoteSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inAmount = null,Object? outAmount = null,Object? slippageBps = null,Object? priceImpactPct = freezed,Object? platformFeeBps = freezed,Object? priorityFeeLamports = freezed,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
inAmount: null == inAmount ? _self.inAmount : inAmount // ignore: cast_nullable_to_non_nullable
as String,outAmount: null == outAmount ? _self.outAmount : outAmount // ignore: cast_nullable_to_non_nullable
as String,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,priceImpactPct: freezed == priceImpactPct ? _self.priceImpactPct : priceImpactPct // ignore: cast_nullable_to_non_nullable
as String?,platformFeeBps: freezed == platformFeeBps ? _self.platformFeeBps : platformFeeBps // ignore: cast_nullable_to_non_nullable
as String?,priorityFeeLamports: freezed == priorityFeeLamports ? _self.priorityFeeLamports : priorityFeeLamports // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapQuoteSummary].
extension EvmSwapQuoteSummaryPatterns on EvmSwapQuoteSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuoteSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuoteSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuoteSummary value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuoteSummary value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuoteSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String inAmount,  String outAmount,  int slippageBps,  String? priceImpactPct,  String? platformFeeBps,  String? priorityFeeLamports,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuoteSummary() when $default != null:
return $default(_that.inAmount,_that.outAmount,_that.slippageBps,_that.priceImpactPct,_that.platformFeeBps,_that.priorityFeeLamports,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String inAmount,  String outAmount,  int slippageBps,  String? priceImpactPct,  String? platformFeeBps,  String? priorityFeeLamports,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteSummary():
return $default(_that.inAmount,_that.outAmount,_that.slippageBps,_that.priceImpactPct,_that.platformFeeBps,_that.priorityFeeLamports,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String inAmount,  String outAmount,  int slippageBps,  String? priceImpactPct,  String? platformFeeBps,  String? priorityFeeLamports,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuoteSummary() when $default != null:
return $default(_that.inAmount,_that.outAmount,_that.slippageBps,_that.priceImpactPct,_that.platformFeeBps,_that.priorityFeeLamports,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapQuoteSummary implements EvmSwapQuoteSummary {
  const _EvmSwapQuoteSummary({required this.inAmount, required this.outAmount, required this.slippageBps, this.priceImpactPct, this.platformFeeBps, this.priorityFeeLamports, this.expiresAt});


@override final  String inAmount;
@override final  String outAmount;
@override final  int slippageBps;
@override final  String? priceImpactPct;
@override final  String? platformFeeBps;
@override final  String? priorityFeeLamports;
@override final  DateTime? expiresAt;

/// Create a copy of EvmSwapQuoteSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuoteSummaryCopyWith<_EvmSwapQuoteSummary> get copyWith => __$EvmSwapQuoteSummaryCopyWithImpl<_EvmSwapQuoteSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuoteSummary&&(identical(other.inAmount, inAmount) || other.inAmount == inAmount)&&(identical(other.outAmount, outAmount) || other.outAmount == outAmount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.priceImpactPct, priceImpactPct) || other.priceImpactPct == priceImpactPct)&&(identical(other.platformFeeBps, platformFeeBps) || other.platformFeeBps == platformFeeBps)&&(identical(other.priorityFeeLamports, priorityFeeLamports) || other.priorityFeeLamports == priorityFeeLamports)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,inAmount,outAmount,slippageBps,priceImpactPct,platformFeeBps,priorityFeeLamports,expiresAt);

@override
String toString() {
  return 'EvmSwapQuoteSummary(inAmount: $inAmount, outAmount: $outAmount, slippageBps: $slippageBps, priceImpactPct: $priceImpactPct, platformFeeBps: $platformFeeBps, priorityFeeLamports: $priorityFeeLamports, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuoteSummaryCopyWith<$Res> implements $EvmSwapQuoteSummaryCopyWith<$Res> {
  factory _$EvmSwapQuoteSummaryCopyWith(_EvmSwapQuoteSummary value, $Res Function(_EvmSwapQuoteSummary) _then) = __$EvmSwapQuoteSummaryCopyWithImpl;
@override @useResult
$Res call({
 String inAmount, String outAmount, int slippageBps, String? priceImpactPct, String? platformFeeBps, String? priorityFeeLamports, DateTime? expiresAt
});




}
/// @nodoc
class __$EvmSwapQuoteSummaryCopyWithImpl<$Res>
    implements _$EvmSwapQuoteSummaryCopyWith<$Res> {
  __$EvmSwapQuoteSummaryCopyWithImpl(this._self, this._then);

  final _EvmSwapQuoteSummary _self;
  final $Res Function(_EvmSwapQuoteSummary) _then;

/// Create a copy of EvmSwapQuoteSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inAmount = null,Object? outAmount = null,Object? slippageBps = null,Object? priceImpactPct = freezed,Object? platformFeeBps = freezed,Object? priorityFeeLamports = freezed,Object? expiresAt = freezed,}) {
  return _then(_EvmSwapQuoteSummary(
inAmount: null == inAmount ? _self.inAmount : inAmount // ignore: cast_nullable_to_non_nullable
as String,outAmount: null == outAmount ? _self.outAmount : outAmount // ignore: cast_nullable_to_non_nullable
as String,slippageBps: null == slippageBps ? _self.slippageBps : slippageBps // ignore: cast_nullable_to_non_nullable
as int,priceImpactPct: freezed == priceImpactPct ? _self.priceImpactPct : priceImpactPct // ignore: cast_nullable_to_non_nullable
as String?,platformFeeBps: freezed == platformFeeBps ? _self.platformFeeBps : platformFeeBps // ignore: cast_nullable_to_non_nullable
as String?,priorityFeeLamports: freezed == priorityFeeLamports ? _self.priorityFeeLamports : priorityFeeLamports // ignore: cast_nullable_to_non_nullable
as String?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$EvmSwapQuote {

 String get chainId; String get aggregator; EvmSwapQuoteSummary get quote; Map<String, dynamic> get aggregatorPayload; Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapQuoteCopyWith<EvmSwapQuote> get copyWith => _$EvmSwapQuoteCopyWithImpl<EvmSwapQuote>(this as EvmSwapQuote, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapQuote&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.quote, quote) || other.quote == quote)&&const DeepCollectionEquality().equals(other.aggregatorPayload, aggregatorPayload)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,quote,const DeepCollectionEquality().hash(aggregatorPayload),const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapQuote(chainId: $chainId, aggregator: $aggregator, quote: $quote, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapQuoteCopyWith<$Res>  {
  factory $EvmSwapQuoteCopyWith(EvmSwapQuote value, $Res Function(EvmSwapQuote) _then) = _$EvmSwapQuoteCopyWithImpl;
@useResult
$Res call({
 String chainId, String aggregator, EvmSwapQuoteSummary quote, Map<String, dynamic> aggregatorPayload, Map<String, dynamic> chainSpecific
});


$EvmSwapQuoteSummaryCopyWith<$Res> get quote;

}
/// @nodoc
class _$EvmSwapQuoteCopyWithImpl<$Res>
    implements $EvmSwapQuoteCopyWith<$Res> {
  _$EvmSwapQuoteCopyWithImpl(this._self, this._then);

  final EvmSwapQuote _self;
  final $Res Function(EvmSwapQuote) _then;

/// Create a copy of EvmSwapQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainId = null,Object? aggregator = null,Object? quote = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as EvmSwapQuoteSummary,aggregatorPayload: null == aggregatorPayload ? _self.aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of EvmSwapQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuoteSummaryCopyWith<$Res> get quote {

  return $EvmSwapQuoteSummaryCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvmSwapQuote].
extension EvmSwapQuotePatterns on EvmSwapQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapQuote value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapQuote value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chainId,  String aggregator,  EvmSwapQuoteSummary quote,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapQuote() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chainId,  String aggregator,  EvmSwapQuoteSummary quote,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuote():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chainId,  String aggregator,  EvmSwapQuoteSummary quote,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapQuote() when $default != null:
return $default(_that.chainId,_that.aggregator,_that.quote,_that.aggregatorPayload,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapQuote implements EvmSwapQuote {
  const _EvmSwapQuote({required this.chainId, required this.aggregator, required this.quote, required final  Map<String, dynamic> aggregatorPayload, required final  Map<String, dynamic> chainSpecific}): _aggregatorPayload = aggregatorPayload,_chainSpecific = chainSpecific;


@override final  String chainId;
@override final  String aggregator;
@override final  EvmSwapQuoteSummary quote;
 final  Map<String, dynamic> _aggregatorPayload;
@override Map<String, dynamic> get aggregatorPayload {
  if (_aggregatorPayload is EqualUnmodifiableMapView) return _aggregatorPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aggregatorPayload);
}

 final  Map<String, dynamic> _chainSpecific;
@override Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapQuoteCopyWith<_EvmSwapQuote> get copyWith => __$EvmSwapQuoteCopyWithImpl<_EvmSwapQuote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapQuote&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.quote, quote) || other.quote == quote)&&const DeepCollectionEquality().equals(other._aggregatorPayload, _aggregatorPayload)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,quote,const DeepCollectionEquality().hash(_aggregatorPayload),const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapQuote(chainId: $chainId, aggregator: $aggregator, quote: $quote, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapQuoteCopyWith<$Res> implements $EvmSwapQuoteCopyWith<$Res> {
  factory _$EvmSwapQuoteCopyWith(_EvmSwapQuote value, $Res Function(_EvmSwapQuote) _then) = __$EvmSwapQuoteCopyWithImpl;
@override @useResult
$Res call({
 String chainId, String aggregator, EvmSwapQuoteSummary quote, Map<String, dynamic> aggregatorPayload, Map<String, dynamic> chainSpecific
});


@override $EvmSwapQuoteSummaryCopyWith<$Res> get quote;

}
/// @nodoc
class __$EvmSwapQuoteCopyWithImpl<$Res>
    implements _$EvmSwapQuoteCopyWith<$Res> {
  __$EvmSwapQuoteCopyWithImpl(this._self, this._then);

  final _EvmSwapQuote _self;
  final $Res Function(_EvmSwapQuote) _then;

/// Create a copy of EvmSwapQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainId = null,Object? aggregator = null,Object? quote = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_EvmSwapQuote(
chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as EvmSwapQuoteSummary,aggregatorPayload: null == aggregatorPayload ? _self._aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of EvmSwapQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuoteSummaryCopyWith<$Res> get quote {

  return $EvmSwapQuoteSummaryCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}
}

/// @nodoc
mixin _$EvmSwapPayload {

 String get to; String get data; String get value; String? get fromAddress; String? get spender; String? get gasLimit; String? get gasPriceWei; String? get unsignedTx; String? get unsignedTxEncoding; String? get nonce; String? get txType; String? get chainId; Map<String, dynamic> get rawPayload;
/// Create a copy of EvmSwapPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapPayloadCopyWith<EvmSwapPayload> get copyWith => _$EvmSwapPayloadCopyWithImpl<EvmSwapPayload>(this as EvmSwapPayload, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapPayload&&(identical(other.to, to) || other.to == to)&&(identical(other.data, data) || other.data == data)&&(identical(other.value, value) || other.value == value)&&(identical(other.fromAddress, fromAddress) || other.fromAddress == fromAddress)&&(identical(other.spender, spender) || other.spender == spender)&&(identical(other.gasLimit, gasLimit) || other.gasLimit == gasLimit)&&(identical(other.gasPriceWei, gasPriceWei) || other.gasPriceWei == gasPriceWei)&&(identical(other.unsignedTx, unsignedTx) || other.unsignedTx == unsignedTx)&&(identical(other.unsignedTxEncoding, unsignedTxEncoding) || other.unsignedTxEncoding == unsignedTxEncoding)&&(identical(other.nonce, nonce) || other.nonce == nonce)&&(identical(other.txType, txType) || other.txType == txType)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&const DeepCollectionEquality().equals(other.rawPayload, rawPayload));
}


@override
int get hashCode => Object.hash(runtimeType,to,data,value,fromAddress,spender,gasLimit,gasPriceWei,unsignedTx,unsignedTxEncoding,nonce,txType,chainId,const DeepCollectionEquality().hash(rawPayload));

@override
String toString() {
  return 'EvmSwapPayload(to: $to, data: $data, value: $value, fromAddress: $fromAddress, spender: $spender, gasLimit: $gasLimit, gasPriceWei: $gasPriceWei, unsignedTx: $unsignedTx, unsignedTxEncoding: $unsignedTxEncoding, nonce: $nonce, txType: $txType, chainId: $chainId, rawPayload: $rawPayload)';
}


}

/// @nodoc
abstract mixin class $EvmSwapPayloadCopyWith<$Res>  {
  factory $EvmSwapPayloadCopyWith(EvmSwapPayload value, $Res Function(EvmSwapPayload) _then) = _$EvmSwapPayloadCopyWithImpl;
@useResult
$Res call({
 String to, String data, String value, String? fromAddress, String? spender, String? gasLimit, String? gasPriceWei, String? unsignedTx, String? unsignedTxEncoding, String? nonce, String? txType, String? chainId, Map<String, dynamic> rawPayload
});




}
/// @nodoc
class _$EvmSwapPayloadCopyWithImpl<$Res>
    implements $EvmSwapPayloadCopyWith<$Res> {
  _$EvmSwapPayloadCopyWithImpl(this._self, this._then);

  final EvmSwapPayload _self;
  final $Res Function(EvmSwapPayload) _then;

/// Create a copy of EvmSwapPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? to = null,Object? data = null,Object? value = null,Object? fromAddress = freezed,Object? spender = freezed,Object? gasLimit = freezed,Object? gasPriceWei = freezed,Object? unsignedTx = freezed,Object? unsignedTxEncoding = freezed,Object? nonce = freezed,Object? txType = freezed,Object? chainId = freezed,Object? rawPayload = null,}) {
  return _then(_self.copyWith(
to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,fromAddress: freezed == fromAddress ? _self.fromAddress : fromAddress // ignore: cast_nullable_to_non_nullable
as String?,spender: freezed == spender ? _self.spender : spender // ignore: cast_nullable_to_non_nullable
as String?,gasLimit: freezed == gasLimit ? _self.gasLimit : gasLimit // ignore: cast_nullable_to_non_nullable
as String?,gasPriceWei: freezed == gasPriceWei ? _self.gasPriceWei : gasPriceWei // ignore: cast_nullable_to_non_nullable
as String?,unsignedTx: freezed == unsignedTx ? _self.unsignedTx : unsignedTx // ignore: cast_nullable_to_non_nullable
as String?,unsignedTxEncoding: freezed == unsignedTxEncoding ? _self.unsignedTxEncoding : unsignedTxEncoding // ignore: cast_nullable_to_non_nullable
as String?,nonce: freezed == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String?,txType: freezed == txType ? _self.txType : txType // ignore: cast_nullable_to_non_nullable
as String?,chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,rawPayload: null == rawPayload ? _self.rawPayload : rawPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapPayload].
extension EvmSwapPayloadPatterns on EvmSwapPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapPayload value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapPayload value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String to,  String data,  String value,  String? fromAddress,  String? spender,  String? gasLimit,  String? gasPriceWei,  String? unsignedTx,  String? unsignedTxEncoding,  String? nonce,  String? txType,  String? chainId,  Map<String, dynamic> rawPayload)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapPayload() when $default != null:
return $default(_that.to,_that.data,_that.value,_that.fromAddress,_that.spender,_that.gasLimit,_that.gasPriceWei,_that.unsignedTx,_that.unsignedTxEncoding,_that.nonce,_that.txType,_that.chainId,_that.rawPayload);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String to,  String data,  String value,  String? fromAddress,  String? spender,  String? gasLimit,  String? gasPriceWei,  String? unsignedTx,  String? unsignedTxEncoding,  String? nonce,  String? txType,  String? chainId,  Map<String, dynamic> rawPayload)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapPayload():
return $default(_that.to,_that.data,_that.value,_that.fromAddress,_that.spender,_that.gasLimit,_that.gasPriceWei,_that.unsignedTx,_that.unsignedTxEncoding,_that.nonce,_that.txType,_that.chainId,_that.rawPayload);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String to,  String data,  String value,  String? fromAddress,  String? spender,  String? gasLimit,  String? gasPriceWei,  String? unsignedTx,  String? unsignedTxEncoding,  String? nonce,  String? txType,  String? chainId,  Map<String, dynamic> rawPayload)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapPayload() when $default != null:
return $default(_that.to,_that.data,_that.value,_that.fromAddress,_that.spender,_that.gasLimit,_that.gasPriceWei,_that.unsignedTx,_that.unsignedTxEncoding,_that.nonce,_that.txType,_that.chainId,_that.rawPayload);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapPayload implements EvmSwapPayload {
  const _EvmSwapPayload({required this.to, required this.data, required this.value, this.fromAddress, this.spender, this.gasLimit, this.gasPriceWei, this.unsignedTx, this.unsignedTxEncoding, this.nonce, this.txType, this.chainId, final  Map<String, dynamic> rawPayload = const <String, dynamic>{}}): _rawPayload = rawPayload;


@override final  String to;
@override final  String data;
@override final  String value;
@override final  String? fromAddress;
@override final  String? spender;
@override final  String? gasLimit;
@override final  String? gasPriceWei;
@override final  String? unsignedTx;
@override final  String? unsignedTxEncoding;
@override final  String? nonce;
@override final  String? txType;
@override final  String? chainId;
 final  Map<String, dynamic> _rawPayload;
@override@JsonKey() Map<String, dynamic> get rawPayload {
  if (_rawPayload is EqualUnmodifiableMapView) return _rawPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rawPayload);
}


/// Create a copy of EvmSwapPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapPayloadCopyWith<_EvmSwapPayload> get copyWith => __$EvmSwapPayloadCopyWithImpl<_EvmSwapPayload>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapPayload&&(identical(other.to, to) || other.to == to)&&(identical(other.data, data) || other.data == data)&&(identical(other.value, value) || other.value == value)&&(identical(other.fromAddress, fromAddress) || other.fromAddress == fromAddress)&&(identical(other.spender, spender) || other.spender == spender)&&(identical(other.gasLimit, gasLimit) || other.gasLimit == gasLimit)&&(identical(other.gasPriceWei, gasPriceWei) || other.gasPriceWei == gasPriceWei)&&(identical(other.unsignedTx, unsignedTx) || other.unsignedTx == unsignedTx)&&(identical(other.unsignedTxEncoding, unsignedTxEncoding) || other.unsignedTxEncoding == unsignedTxEncoding)&&(identical(other.nonce, nonce) || other.nonce == nonce)&&(identical(other.txType, txType) || other.txType == txType)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&const DeepCollectionEquality().equals(other._rawPayload, _rawPayload));
}


@override
int get hashCode => Object.hash(runtimeType,to,data,value,fromAddress,spender,gasLimit,gasPriceWei,unsignedTx,unsignedTxEncoding,nonce,txType,chainId,const DeepCollectionEquality().hash(_rawPayload));

@override
String toString() {
  return 'EvmSwapPayload(to: $to, data: $data, value: $value, fromAddress: $fromAddress, spender: $spender, gasLimit: $gasLimit, gasPriceWei: $gasPriceWei, unsignedTx: $unsignedTx, unsignedTxEncoding: $unsignedTxEncoding, nonce: $nonce, txType: $txType, chainId: $chainId, rawPayload: $rawPayload)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapPayloadCopyWith<$Res> implements $EvmSwapPayloadCopyWith<$Res> {
  factory _$EvmSwapPayloadCopyWith(_EvmSwapPayload value, $Res Function(_EvmSwapPayload) _then) = __$EvmSwapPayloadCopyWithImpl;
@override @useResult
$Res call({
 String to, String data, String value, String? fromAddress, String? spender, String? gasLimit, String? gasPriceWei, String? unsignedTx, String? unsignedTxEncoding, String? nonce, String? txType, String? chainId, Map<String, dynamic> rawPayload
});




}
/// @nodoc
class __$EvmSwapPayloadCopyWithImpl<$Res>
    implements _$EvmSwapPayloadCopyWith<$Res> {
  __$EvmSwapPayloadCopyWithImpl(this._self, this._then);

  final _EvmSwapPayload _self;
  final $Res Function(_EvmSwapPayload) _then;

/// Create a copy of EvmSwapPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? to = null,Object? data = null,Object? value = null,Object? fromAddress = freezed,Object? spender = freezed,Object? gasLimit = freezed,Object? gasPriceWei = freezed,Object? unsignedTx = freezed,Object? unsignedTxEncoding = freezed,Object? nonce = freezed,Object? txType = freezed,Object? chainId = freezed,Object? rawPayload = null,}) {
  return _then(_EvmSwapPayload(
to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,fromAddress: freezed == fromAddress ? _self.fromAddress : fromAddress // ignore: cast_nullable_to_non_nullable
as String?,spender: freezed == spender ? _self.spender : spender // ignore: cast_nullable_to_non_nullable
as String?,gasLimit: freezed == gasLimit ? _self.gasLimit : gasLimit // ignore: cast_nullable_to_non_nullable
as String?,gasPriceWei: freezed == gasPriceWei ? _self.gasPriceWei : gasPriceWei // ignore: cast_nullable_to_non_nullable
as String?,unsignedTx: freezed == unsignedTx ? _self.unsignedTx : unsignedTx // ignore: cast_nullable_to_non_nullable
as String?,unsignedTxEncoding: freezed == unsignedTxEncoding ? _self.unsignedTxEncoding : unsignedTxEncoding // ignore: cast_nullable_to_non_nullable
as String?,nonce: freezed == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String?,txType: freezed == txType ? _self.txType : txType // ignore: cast_nullable_to_non_nullable
as String?,chainId: freezed == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String?,rawPayload: null == rawPayload ? _self._rawPayload : rawPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$EvmSwapBuildResult {

 String get chainId; String get aggregator; EvmSwapPayload get evmPayload; Map<String, dynamic> get aggregatorPayload; Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapBuildResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapBuildResultCopyWith<EvmSwapBuildResult> get copyWith => _$EvmSwapBuildResultCopyWithImpl<EvmSwapBuildResult>(this as EvmSwapBuildResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapBuildResult&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.evmPayload, evmPayload) || other.evmPayload == evmPayload)&&const DeepCollectionEquality().equals(other.aggregatorPayload, aggregatorPayload)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,evmPayload,const DeepCollectionEquality().hash(aggregatorPayload),const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapBuildResult(chainId: $chainId, aggregator: $aggregator, evmPayload: $evmPayload, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapBuildResultCopyWith<$Res>  {
  factory $EvmSwapBuildResultCopyWith(EvmSwapBuildResult value, $Res Function(EvmSwapBuildResult) _then) = _$EvmSwapBuildResultCopyWithImpl;
@useResult
$Res call({
 String chainId, String aggregator, EvmSwapPayload evmPayload, Map<String, dynamic> aggregatorPayload, Map<String, dynamic> chainSpecific
});


$EvmSwapPayloadCopyWith<$Res> get evmPayload;

}
/// @nodoc
class _$EvmSwapBuildResultCopyWithImpl<$Res>
    implements $EvmSwapBuildResultCopyWith<$Res> {
  _$EvmSwapBuildResultCopyWithImpl(this._self, this._then);

  final EvmSwapBuildResult _self;
  final $Res Function(EvmSwapBuildResult) _then;

/// Create a copy of EvmSwapBuildResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chainId = null,Object? aggregator = null,Object? evmPayload = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,evmPayload: null == evmPayload ? _self.evmPayload : evmPayload // ignore: cast_nullable_to_non_nullable
as EvmSwapPayload,aggregatorPayload: null == aggregatorPayload ? _self.aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}
/// Create a copy of EvmSwapBuildResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapPayloadCopyWith<$Res> get evmPayload {

  return $EvmSwapPayloadCopyWith<$Res>(_self.evmPayload, (value) {
    return _then(_self.copyWith(evmPayload: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvmSwapBuildResult].
extension EvmSwapBuildResultPatterns on EvmSwapBuildResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapBuildResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapBuildResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapBuildResult value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapBuildResult value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapBuildResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chainId,  String aggregator,  EvmSwapPayload evmPayload,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapBuildResult() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chainId,  String aggregator,  EvmSwapPayload evmPayload,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildResult():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chainId,  String aggregator,  EvmSwapPayload evmPayload,  Map<String, dynamic> aggregatorPayload,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapBuildResult() when $default != null:
return $default(_that.chainId,_that.aggregator,_that.evmPayload,_that.aggregatorPayload,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapBuildResult implements EvmSwapBuildResult {
  const _EvmSwapBuildResult({required this.chainId, required this.aggregator, required this.evmPayload, required final  Map<String, dynamic> aggregatorPayload, required final  Map<String, dynamic> chainSpecific}): _aggregatorPayload = aggregatorPayload,_chainSpecific = chainSpecific;


@override final  String chainId;
@override final  String aggregator;
@override final  EvmSwapPayload evmPayload;
 final  Map<String, dynamic> _aggregatorPayload;
@override Map<String, dynamic> get aggregatorPayload {
  if (_aggregatorPayload is EqualUnmodifiableMapView) return _aggregatorPayload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_aggregatorPayload);
}

 final  Map<String, dynamic> _chainSpecific;
@override Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapBuildResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapBuildResultCopyWith<_EvmSwapBuildResult> get copyWith => __$EvmSwapBuildResultCopyWithImpl<_EvmSwapBuildResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapBuildResult&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.aggregator, aggregator) || other.aggregator == aggregator)&&(identical(other.evmPayload, evmPayload) || other.evmPayload == evmPayload)&&const DeepCollectionEquality().equals(other._aggregatorPayload, _aggregatorPayload)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,chainId,aggregator,evmPayload,const DeepCollectionEquality().hash(_aggregatorPayload),const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapBuildResult(chainId: $chainId, aggregator: $aggregator, evmPayload: $evmPayload, aggregatorPayload: $aggregatorPayload, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapBuildResultCopyWith<$Res> implements $EvmSwapBuildResultCopyWith<$Res> {
  factory _$EvmSwapBuildResultCopyWith(_EvmSwapBuildResult value, $Res Function(_EvmSwapBuildResult) _then) = __$EvmSwapBuildResultCopyWithImpl;
@override @useResult
$Res call({
 String chainId, String aggregator, EvmSwapPayload evmPayload, Map<String, dynamic> aggregatorPayload, Map<String, dynamic> chainSpecific
});


@override $EvmSwapPayloadCopyWith<$Res> get evmPayload;

}
/// @nodoc
class __$EvmSwapBuildResultCopyWithImpl<$Res>
    implements _$EvmSwapBuildResultCopyWith<$Res> {
  __$EvmSwapBuildResultCopyWithImpl(this._self, this._then);

  final _EvmSwapBuildResult _self;
  final $Res Function(_EvmSwapBuildResult) _then;

/// Create a copy of EvmSwapBuildResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainId = null,Object? aggregator = null,Object? evmPayload = null,Object? aggregatorPayload = null,Object? chainSpecific = null,}) {
  return _then(_EvmSwapBuildResult(
chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,aggregator: null == aggregator ? _self.aggregator : aggregator // ignore: cast_nullable_to_non_nullable
as String,evmPayload: null == evmPayload ? _self.evmPayload : evmPayload // ignore: cast_nullable_to_non_nullable
as EvmSwapPayload,aggregatorPayload: null == aggregatorPayload ? _self._aggregatorPayload : aggregatorPayload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

/// Create a copy of EvmSwapBuildResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapPayloadCopyWith<$Res> get evmPayload {

  return $EvmSwapPayloadCopyWith<$Res>(_self.evmPayload, (value) {
    return _then(_self.copyWith(evmPayload: value));
  });
}
}

/// @nodoc
mixin _$EvmSwapSubmitResult {

 String get txHash; String get chainId; EvmSwapTransactionStatus get status; DateTime? get submittedAt; Map<String, dynamic> get chainSpecific;
/// Create a copy of EvmSwapSubmitResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapSubmitResultCopyWith<EvmSwapSubmitResult> get copyWith => _$EvmSwapSubmitResultCopyWithImpl<EvmSwapSubmitResult>(this as EvmSwapSubmitResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapSubmitResult&&(identical(other.txHash, txHash) || other.txHash == txHash)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,txHash,chainId,status,submittedAt,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitResult(txHash: $txHash, chainId: $chainId, status: $status, submittedAt: $submittedAt, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $EvmSwapSubmitResultCopyWith<$Res>  {
  factory $EvmSwapSubmitResultCopyWith(EvmSwapSubmitResult value, $Res Function(EvmSwapSubmitResult) _then) = _$EvmSwapSubmitResultCopyWithImpl;
@useResult
$Res call({
 String txHash, String chainId, EvmSwapTransactionStatus status, DateTime? submittedAt, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$EvmSwapSubmitResultCopyWithImpl<$Res>
    implements $EvmSwapSubmitResultCopyWith<$Res> {
  _$EvmSwapSubmitResultCopyWithImpl(this._self, this._then);

  final EvmSwapSubmitResult _self;
  final $Res Function(EvmSwapSubmitResult) _then;

/// Create a copy of EvmSwapSubmitResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? txHash = null,Object? chainId = null,Object? status = null,Object? submittedAt = freezed,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
txHash: null == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EvmSwapTransactionStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvmSwapSubmitResult].
extension EvmSwapSubmitResultPatterns on EvmSwapSubmitResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapSubmitResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapSubmitResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapSubmitResult value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapSubmitResult value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapSubmitResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String txHash,  String chainId,  EvmSwapTransactionStatus status,  DateTime? submittedAt,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapSubmitResult() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String txHash,  String chainId,  EvmSwapTransactionStatus status,  DateTime? submittedAt,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitResult():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String txHash,  String chainId,  EvmSwapTransactionStatus status,  DateTime? submittedAt,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapSubmitResult() when $default != null:
return $default(_that.txHash,_that.chainId,_that.status,_that.submittedAt,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapSubmitResult implements EvmSwapSubmitResult {
  const _EvmSwapSubmitResult({required this.txHash, required this.chainId, required this.status, this.submittedAt, final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _chainSpecific = chainSpecific;


@override final  String txHash;
@override final  String chainId;
@override final  EvmSwapTransactionStatus status;
@override final  DateTime? submittedAt;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey() Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of EvmSwapSubmitResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapSubmitResultCopyWith<_EvmSwapSubmitResult> get copyWith => __$EvmSwapSubmitResultCopyWithImpl<_EvmSwapSubmitResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapSubmitResult&&(identical(other.txHash, txHash) || other.txHash == txHash)&&(identical(other.chainId, chainId) || other.chainId == chainId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,txHash,chainId,status,submittedAt,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'EvmSwapSubmitResult(txHash: $txHash, chainId: $chainId, status: $status, submittedAt: $submittedAt, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapSubmitResultCopyWith<$Res> implements $EvmSwapSubmitResultCopyWith<$Res> {
  factory _$EvmSwapSubmitResultCopyWith(_EvmSwapSubmitResult value, $Res Function(_EvmSwapSubmitResult) _then) = __$EvmSwapSubmitResultCopyWithImpl;
@override @useResult
$Res call({
 String txHash, String chainId, EvmSwapTransactionStatus status, DateTime? submittedAt, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$EvmSwapSubmitResultCopyWithImpl<$Res>
    implements _$EvmSwapSubmitResultCopyWith<$Res> {
  __$EvmSwapSubmitResultCopyWithImpl(this._self, this._then);

  final _EvmSwapSubmitResult _self;
  final $Res Function(_EvmSwapSubmitResult) _then;

/// Create a copy of EvmSwapSubmitResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? txHash = null,Object? chainId = null,Object? status = null,Object? submittedAt = freezed,Object? chainSpecific = null,}) {
  return _then(_EvmSwapSubmitResult(
txHash: null == txHash ? _self.txHash : txHash // ignore: cast_nullable_to_non_nullable
as String,chainId: null == chainId ? _self.chainId : chainId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EvmSwapTransactionStatus,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
