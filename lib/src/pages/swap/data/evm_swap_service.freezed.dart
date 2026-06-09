// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evm_swap_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EvmSwapExecutionRequest {

 String get chainKey; String get wallet; String get inputMint; String get outputMint; String get amount; int get slippageBps; bool get onlyDirectRoutes;
/// Create a copy of EvmSwapExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapExecutionRequestCopyWith<EvmSwapExecutionRequest> get copyWith => _$EvmSwapExecutionRequestCopyWithImpl<EvmSwapExecutionRequest>(this as EvmSwapExecutionRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapExecutionRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inputMint, inputMint) || other.inputMint == inputMint)&&(identical(other.outputMint, outputMint) || other.outputMint == outputMint)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.onlyDirectRoutes, onlyDirectRoutes) || other.onlyDirectRoutes == onlyDirectRoutes));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,wallet,inputMint,outputMint,amount,slippageBps,onlyDirectRoutes);

@override
String toString() {
  return 'EvmSwapExecutionRequest(chainKey: $chainKey, wallet: $wallet, inputMint: $inputMint, outputMint: $outputMint, amount: $amount, slippageBps: $slippageBps, onlyDirectRoutes: $onlyDirectRoutes)';
}


}

/// @nodoc
abstract mixin class $EvmSwapExecutionRequestCopyWith<$Res>  {
  factory $EvmSwapExecutionRequestCopyWith(EvmSwapExecutionRequest value, $Res Function(EvmSwapExecutionRequest) _then) = _$EvmSwapExecutionRequestCopyWithImpl;
@useResult
$Res call({
 String chainKey, String wallet, String inputMint, String outputMint, String amount, int slippageBps, bool onlyDirectRoutes
});




}
/// @nodoc
class _$EvmSwapExecutionRequestCopyWithImpl<$Res>
    implements $EvmSwapExecutionRequestCopyWith<$Res> {
  _$EvmSwapExecutionRequestCopyWithImpl(this._self, this._then);

  final EvmSwapExecutionRequest _self;
  final $Res Function(EvmSwapExecutionRequest) _then;

/// Create a copy of EvmSwapExecutionRequest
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


/// Adds pattern-matching-related methods to [EvmSwapExecutionRequest].
extension EvmSwapExecutionRequestPatterns on EvmSwapExecutionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapExecutionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapExecutionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapExecutionRequest value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapExecutionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapExecutionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapExecutionRequest() when $default != null:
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
case _EvmSwapExecutionRequest() when $default != null:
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
case _EvmSwapExecutionRequest():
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
case _EvmSwapExecutionRequest() when $default != null:
return $default(_that.chainKey,_that.wallet,_that.inputMint,_that.outputMint,_that.amount,_that.slippageBps,_that.onlyDirectRoutes);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapExecutionRequest implements EvmSwapExecutionRequest {
  const _EvmSwapExecutionRequest({required this.chainKey, required this.wallet, required this.inputMint, required this.outputMint, required this.amount, required this.slippageBps, this.onlyDirectRoutes = true});
  

@override final  String chainKey;
@override final  String wallet;
@override final  String inputMint;
@override final  String outputMint;
@override final  String amount;
@override final  int slippageBps;
@override@JsonKey() final  bool onlyDirectRoutes;

/// Create a copy of EvmSwapExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapExecutionRequestCopyWith<_EvmSwapExecutionRequest> get copyWith => __$EvmSwapExecutionRequestCopyWithImpl<_EvmSwapExecutionRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapExecutionRequest&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.inputMint, inputMint) || other.inputMint == inputMint)&&(identical(other.outputMint, outputMint) || other.outputMint == outputMint)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.slippageBps, slippageBps) || other.slippageBps == slippageBps)&&(identical(other.onlyDirectRoutes, onlyDirectRoutes) || other.onlyDirectRoutes == onlyDirectRoutes));
}


@override
int get hashCode => Object.hash(runtimeType,chainKey,wallet,inputMint,outputMint,amount,slippageBps,onlyDirectRoutes);

@override
String toString() {
  return 'EvmSwapExecutionRequest(chainKey: $chainKey, wallet: $wallet, inputMint: $inputMint, outputMint: $outputMint, amount: $amount, slippageBps: $slippageBps, onlyDirectRoutes: $onlyDirectRoutes)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapExecutionRequestCopyWith<$Res> implements $EvmSwapExecutionRequestCopyWith<$Res> {
  factory _$EvmSwapExecutionRequestCopyWith(_EvmSwapExecutionRequest value, $Res Function(_EvmSwapExecutionRequest) _then) = __$EvmSwapExecutionRequestCopyWithImpl;
@override @useResult
$Res call({
 String chainKey, String wallet, String inputMint, String outputMint, String amount, int slippageBps, bool onlyDirectRoutes
});




}
/// @nodoc
class __$EvmSwapExecutionRequestCopyWithImpl<$Res>
    implements _$EvmSwapExecutionRequestCopyWith<$Res> {
  __$EvmSwapExecutionRequestCopyWithImpl(this._self, this._then);

  final _EvmSwapExecutionRequest _self;
  final $Res Function(_EvmSwapExecutionRequest) _then;

/// Create a copy of EvmSwapExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chainKey = null,Object? wallet = null,Object? inputMint = null,Object? outputMint = null,Object? amount = null,Object? slippageBps = null,Object? onlyDirectRoutes = null,}) {
  return _then(_EvmSwapExecutionRequest(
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
mixin _$EvmSwapExecutionResult {

 EvmSwapQuote get quote; EvmSwapBuildResult get build; EvmSignedSwapTransaction get signedTransaction; EvmSwapSubmitResult get submission; List<String> get approvalTransactionHashes;
/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvmSwapExecutionResultCopyWith<EvmSwapExecutionResult> get copyWith => _$EvmSwapExecutionResultCopyWithImpl<EvmSwapExecutionResult>(this as EvmSwapExecutionResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvmSwapExecutionResult&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.build, build) || other.build == build)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.submission, submission) || other.submission == submission)&&const DeepCollectionEquality().equals(other.approvalTransactionHashes, approvalTransactionHashes));
}


@override
int get hashCode => Object.hash(runtimeType,quote,build,signedTransaction,submission,const DeepCollectionEquality().hash(approvalTransactionHashes));

@override
String toString() {
  return 'EvmSwapExecutionResult(quote: $quote, build: $build, signedTransaction: $signedTransaction, submission: $submission, approvalTransactionHashes: $approvalTransactionHashes)';
}


}

/// @nodoc
abstract mixin class $EvmSwapExecutionResultCopyWith<$Res>  {
  factory $EvmSwapExecutionResultCopyWith(EvmSwapExecutionResult value, $Res Function(EvmSwapExecutionResult) _then) = _$EvmSwapExecutionResultCopyWithImpl;
@useResult
$Res call({
 EvmSwapQuote quote, EvmSwapBuildResult build, EvmSignedSwapTransaction signedTransaction, EvmSwapSubmitResult submission, List<String> approvalTransactionHashes
});


$EvmSwapQuoteCopyWith<$Res> get quote;$EvmSwapBuildResultCopyWith<$Res> get build;$EvmSwapSubmitResultCopyWith<$Res> get submission;

}
/// @nodoc
class _$EvmSwapExecutionResultCopyWithImpl<$Res>
    implements $EvmSwapExecutionResultCopyWith<$Res> {
  _$EvmSwapExecutionResultCopyWithImpl(this._self, this._then);

  final EvmSwapExecutionResult _self;
  final $Res Function(EvmSwapExecutionResult) _then;

/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quote = null,Object? build = null,Object? signedTransaction = null,Object? submission = null,Object? approvalTransactionHashes = null,}) {
  return _then(_self.copyWith(
quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as EvmSwapQuote,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as EvmSwapBuildResult,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as EvmSignedSwapTransaction,submission: null == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as EvmSwapSubmitResult,approvalTransactionHashes: null == approvalTransactionHashes ? _self.approvalTransactionHashes : approvalTransactionHashes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuoteCopyWith<$Res> get quote {
  
  return $EvmSwapQuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapBuildResultCopyWith<$Res> get build {
  
  return $EvmSwapBuildResultCopyWith<$Res>(_self.build, (value) {
    return _then(_self.copyWith(build: value));
  });
}/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapSubmitResultCopyWith<$Res> get submission {
  
  return $EvmSwapSubmitResultCopyWith<$Res>(_self.submission, (value) {
    return _then(_self.copyWith(submission: value));
  });
}
}


/// Adds pattern-matching-related methods to [EvmSwapExecutionResult].
extension EvmSwapExecutionResultPatterns on EvmSwapExecutionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvmSwapExecutionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvmSwapExecutionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvmSwapExecutionResult value)  $default,){
final _that = this;
switch (_that) {
case _EvmSwapExecutionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvmSwapExecutionResult value)?  $default,){
final _that = this;
switch (_that) {
case _EvmSwapExecutionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EvmSwapQuote quote,  EvmSwapBuildResult build,  EvmSignedSwapTransaction signedTransaction,  EvmSwapSubmitResult submission,  List<String> approvalTransactionHashes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvmSwapExecutionResult() when $default != null:
return $default(_that.quote,_that.build,_that.signedTransaction,_that.submission,_that.approvalTransactionHashes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EvmSwapQuote quote,  EvmSwapBuildResult build,  EvmSignedSwapTransaction signedTransaction,  EvmSwapSubmitResult submission,  List<String> approvalTransactionHashes)  $default,) {final _that = this;
switch (_that) {
case _EvmSwapExecutionResult():
return $default(_that.quote,_that.build,_that.signedTransaction,_that.submission,_that.approvalTransactionHashes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EvmSwapQuote quote,  EvmSwapBuildResult build,  EvmSignedSwapTransaction signedTransaction,  EvmSwapSubmitResult submission,  List<String> approvalTransactionHashes)?  $default,) {final _that = this;
switch (_that) {
case _EvmSwapExecutionResult() when $default != null:
return $default(_that.quote,_that.build,_that.signedTransaction,_that.submission,_that.approvalTransactionHashes);case _:
  return null;

}
}

}

/// @nodoc


class _EvmSwapExecutionResult implements EvmSwapExecutionResult {
  const _EvmSwapExecutionResult({required this.quote, required this.build, required this.signedTransaction, required this.submission, final  List<String> approvalTransactionHashes = const <String>[]}): _approvalTransactionHashes = approvalTransactionHashes;
  

@override final  EvmSwapQuote quote;
@override final  EvmSwapBuildResult build;
@override final  EvmSignedSwapTransaction signedTransaction;
@override final  EvmSwapSubmitResult submission;
 final  List<String> _approvalTransactionHashes;
@override@JsonKey() List<String> get approvalTransactionHashes {
  if (_approvalTransactionHashes is EqualUnmodifiableListView) return _approvalTransactionHashes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_approvalTransactionHashes);
}


/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvmSwapExecutionResultCopyWith<_EvmSwapExecutionResult> get copyWith => __$EvmSwapExecutionResultCopyWithImpl<_EvmSwapExecutionResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvmSwapExecutionResult&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.build, build) || other.build == build)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.submission, submission) || other.submission == submission)&&const DeepCollectionEquality().equals(other._approvalTransactionHashes, _approvalTransactionHashes));
}


@override
int get hashCode => Object.hash(runtimeType,quote,build,signedTransaction,submission,const DeepCollectionEquality().hash(_approvalTransactionHashes));

@override
String toString() {
  return 'EvmSwapExecutionResult(quote: $quote, build: $build, signedTransaction: $signedTransaction, submission: $submission, approvalTransactionHashes: $approvalTransactionHashes)';
}


}

/// @nodoc
abstract mixin class _$EvmSwapExecutionResultCopyWith<$Res> implements $EvmSwapExecutionResultCopyWith<$Res> {
  factory _$EvmSwapExecutionResultCopyWith(_EvmSwapExecutionResult value, $Res Function(_EvmSwapExecutionResult) _then) = __$EvmSwapExecutionResultCopyWithImpl;
@override @useResult
$Res call({
 EvmSwapQuote quote, EvmSwapBuildResult build, EvmSignedSwapTransaction signedTransaction, EvmSwapSubmitResult submission, List<String> approvalTransactionHashes
});


@override $EvmSwapQuoteCopyWith<$Res> get quote;@override $EvmSwapBuildResultCopyWith<$Res> get build;@override $EvmSwapSubmitResultCopyWith<$Res> get submission;

}
/// @nodoc
class __$EvmSwapExecutionResultCopyWithImpl<$Res>
    implements _$EvmSwapExecutionResultCopyWith<$Res> {
  __$EvmSwapExecutionResultCopyWithImpl(this._self, this._then);

  final _EvmSwapExecutionResult _self;
  final $Res Function(_EvmSwapExecutionResult) _then;

/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quote = null,Object? build = null,Object? signedTransaction = null,Object? submission = null,Object? approvalTransactionHashes = null,}) {
  return _then(_EvmSwapExecutionResult(
quote: null == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as EvmSwapQuote,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as EvmSwapBuildResult,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as EvmSignedSwapTransaction,submission: null == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as EvmSwapSubmitResult,approvalTransactionHashes: null == approvalTransactionHashes ? _self._approvalTransactionHashes : approvalTransactionHashes // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapQuoteCopyWith<$Res> get quote {
  
  return $EvmSwapQuoteCopyWith<$Res>(_self.quote, (value) {
    return _then(_self.copyWith(quote: value));
  });
}/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapBuildResultCopyWith<$Res> get build {
  
  return $EvmSwapBuildResultCopyWith<$Res>(_self.build, (value) {
    return _then(_self.copyWith(build: value));
  });
}/// Create a copy of EvmSwapExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EvmSwapSubmitResultCopyWith<$Res> get submission {
  
  return $EvmSwapSubmitResultCopyWith<$Res>(_self.submission, (value) {
    return _then(_self.copyWith(submission: value));
  });
}
}

// dart format on
