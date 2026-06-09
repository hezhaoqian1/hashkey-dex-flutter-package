// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'solana_treasury_withdraw_api.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TreasuryBuildWithdrawalRequest {

 String get chain; String get sourceAddress; String get destinationAddress; String get tokenAddress; String get amount; Map<String, dynamic> get chainSpecific;
/// Create a copy of TreasuryBuildWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasuryBuildWithdrawalRequestCopyWith<TreasuryBuildWithdrawalRequest> get copyWith => _$TreasuryBuildWithdrawalRequestCopyWithImpl<TreasuryBuildWithdrawalRequest>(this as TreasuryBuildWithdrawalRequest, _$identity);

  /// Serializes this TreasuryBuildWithdrawalRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasuryBuildWithdrawalRequest&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.sourceAddress, sourceAddress) || other.sourceAddress == sourceAddress)&&(identical(other.destinationAddress, destinationAddress) || other.destinationAddress == destinationAddress)&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.amount, amount) || other.amount == amount)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chain,sourceAddress,destinationAddress,tokenAddress,amount,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'TreasuryBuildWithdrawalRequest(chain: $chain, sourceAddress: $sourceAddress, destinationAddress: $destinationAddress, tokenAddress: $tokenAddress, amount: $amount, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $TreasuryBuildWithdrawalRequestCopyWith<$Res>  {
  factory $TreasuryBuildWithdrawalRequestCopyWith(TreasuryBuildWithdrawalRequest value, $Res Function(TreasuryBuildWithdrawalRequest) _then) = _$TreasuryBuildWithdrawalRequestCopyWithImpl;
@useResult
$Res call({
 String chain, String sourceAddress, String destinationAddress, String tokenAddress, String amount, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$TreasuryBuildWithdrawalRequestCopyWithImpl<$Res>
    implements $TreasuryBuildWithdrawalRequestCopyWith<$Res> {
  _$TreasuryBuildWithdrawalRequestCopyWithImpl(this._self, this._then);

  final TreasuryBuildWithdrawalRequest _self;
  final $Res Function(TreasuryBuildWithdrawalRequest) _then;

/// Create a copy of TreasuryBuildWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chain = null,Object? sourceAddress = null,Object? destinationAddress = null,Object? tokenAddress = null,Object? amount = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,sourceAddress: null == sourceAddress ? _self.sourceAddress : sourceAddress // ignore: cast_nullable_to_non_nullable
as String,destinationAddress: null == destinationAddress ? _self.destinationAddress : destinationAddress // ignore: cast_nullable_to_non_nullable
as String,tokenAddress: null == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [TreasuryBuildWithdrawalRequest].
extension TreasuryBuildWithdrawalRequestPatterns on TreasuryBuildWithdrawalRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasuryBuildWithdrawalRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawalRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasuryBuildWithdrawalRequest value)  $default,){
final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawalRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasuryBuildWithdrawalRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawalRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chain,  String sourceAddress,  String destinationAddress,  String tokenAddress,  String amount,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawalRequest() when $default != null:
return $default(_that.chain,_that.sourceAddress,_that.destinationAddress,_that.tokenAddress,_that.amount,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chain,  String sourceAddress,  String destinationAddress,  String tokenAddress,  String amount,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawalRequest():
return $default(_that.chain,_that.sourceAddress,_that.destinationAddress,_that.tokenAddress,_that.amount,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chain,  String sourceAddress,  String destinationAddress,  String tokenAddress,  String amount,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawalRequest() when $default != null:
return $default(_that.chain,_that.sourceAddress,_that.destinationAddress,_that.tokenAddress,_that.amount,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _TreasuryBuildWithdrawalRequest implements TreasuryBuildWithdrawalRequest {
  const _TreasuryBuildWithdrawalRequest({required this.chain, required this.sourceAddress, required this.destinationAddress, required this.tokenAddress, required this.amount, final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _chainSpecific = chainSpecific;
  factory _TreasuryBuildWithdrawalRequest.fromJson(Map<String, dynamic> json) => _$TreasuryBuildWithdrawalRequestFromJson(json);

@override final  String chain;
@override final  String sourceAddress;
@override final  String destinationAddress;
@override final  String tokenAddress;
@override final  String amount;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey() Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of TreasuryBuildWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasuryBuildWithdrawalRequestCopyWith<_TreasuryBuildWithdrawalRequest> get copyWith => __$TreasuryBuildWithdrawalRequestCopyWithImpl<_TreasuryBuildWithdrawalRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasuryBuildWithdrawalRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasuryBuildWithdrawalRequest&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.sourceAddress, sourceAddress) || other.sourceAddress == sourceAddress)&&(identical(other.destinationAddress, destinationAddress) || other.destinationAddress == destinationAddress)&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.amount, amount) || other.amount == amount)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,chain,sourceAddress,destinationAddress,tokenAddress,amount,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'TreasuryBuildWithdrawalRequest(chain: $chain, sourceAddress: $sourceAddress, destinationAddress: $destinationAddress, tokenAddress: $tokenAddress, amount: $amount, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$TreasuryBuildWithdrawalRequestCopyWith<$Res> implements $TreasuryBuildWithdrawalRequestCopyWith<$Res> {
  factory _$TreasuryBuildWithdrawalRequestCopyWith(_TreasuryBuildWithdrawalRequest value, $Res Function(_TreasuryBuildWithdrawalRequest) _then) = __$TreasuryBuildWithdrawalRequestCopyWithImpl;
@override @useResult
$Res call({
 String chain, String sourceAddress, String destinationAddress, String tokenAddress, String amount, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$TreasuryBuildWithdrawalRequestCopyWithImpl<$Res>
    implements _$TreasuryBuildWithdrawalRequestCopyWith<$Res> {
  __$TreasuryBuildWithdrawalRequestCopyWithImpl(this._self, this._then);

  final _TreasuryBuildWithdrawalRequest _self;
  final $Res Function(_TreasuryBuildWithdrawalRequest) _then;

/// Create a copy of TreasuryBuildWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chain = null,Object? sourceAddress = null,Object? destinationAddress = null,Object? tokenAddress = null,Object? amount = null,Object? chainSpecific = null,}) {
  return _then(_TreasuryBuildWithdrawalRequest(
chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,sourceAddress: null == sourceAddress ? _self.sourceAddress : sourceAddress // ignore: cast_nullable_to_non_nullable
as String,destinationAddress: null == destinationAddress ? _self.destinationAddress : destinationAddress // ignore: cast_nullable_to_non_nullable
as String,tokenAddress: null == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$TreasuryBuildWithdrawal {

 String get transferId;@JsonKey(fromJson: _readWithdrawalStatus) TreasuryWithdrawalStatus get status; String get unsignedTransaction; String get chain; String get unsignedTransactionEncoding; Map<String, dynamic>? get buildMetadata;
/// Create a copy of TreasuryBuildWithdrawal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasuryBuildWithdrawalCopyWith<TreasuryBuildWithdrawal> get copyWith => _$TreasuryBuildWithdrawalCopyWithImpl<TreasuryBuildWithdrawal>(this as TreasuryBuildWithdrawal, _$identity);

  /// Serializes this TreasuryBuildWithdrawal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasuryBuildWithdrawal&&(identical(other.transferId, transferId) || other.transferId == transferId)&&(identical(other.status, status) || other.status == status)&&(identical(other.unsignedTransaction, unsignedTransaction) || other.unsignedTransaction == unsignedTransaction)&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.unsignedTransactionEncoding, unsignedTransactionEncoding) || other.unsignedTransactionEncoding == unsignedTransactionEncoding)&&const DeepCollectionEquality().equals(other.buildMetadata, buildMetadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transferId,status,unsignedTransaction,chain,unsignedTransactionEncoding,const DeepCollectionEquality().hash(buildMetadata));

@override
String toString() {
  return 'TreasuryBuildWithdrawal(transferId: $transferId, status: $status, unsignedTransaction: $unsignedTransaction, chain: $chain, unsignedTransactionEncoding: $unsignedTransactionEncoding, buildMetadata: $buildMetadata)';
}


}

/// @nodoc
abstract mixin class $TreasuryBuildWithdrawalCopyWith<$Res>  {
  factory $TreasuryBuildWithdrawalCopyWith(TreasuryBuildWithdrawal value, $Res Function(TreasuryBuildWithdrawal) _then) = _$TreasuryBuildWithdrawalCopyWithImpl;
@useResult
$Res call({
 String transferId,@JsonKey(fromJson: _readWithdrawalStatus) TreasuryWithdrawalStatus status, String unsignedTransaction, String chain, String unsignedTransactionEncoding, Map<String, dynamic>? buildMetadata
});




}
/// @nodoc
class _$TreasuryBuildWithdrawalCopyWithImpl<$Res>
    implements $TreasuryBuildWithdrawalCopyWith<$Res> {
  _$TreasuryBuildWithdrawalCopyWithImpl(this._self, this._then);

  final TreasuryBuildWithdrawal _self;
  final $Res Function(TreasuryBuildWithdrawal) _then;

/// Create a copy of TreasuryBuildWithdrawal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transferId = null,Object? status = null,Object? unsignedTransaction = null,Object? chain = null,Object? unsignedTransactionEncoding = null,Object? buildMetadata = freezed,}) {
  return _then(_self.copyWith(
transferId: null == transferId ? _self.transferId : transferId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TreasuryWithdrawalStatus,unsignedTransaction: null == unsignedTransaction ? _self.unsignedTransaction : unsignedTransaction // ignore: cast_nullable_to_non_nullable
as String,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,unsignedTransactionEncoding: null == unsignedTransactionEncoding ? _self.unsignedTransactionEncoding : unsignedTransactionEncoding // ignore: cast_nullable_to_non_nullable
as String,buildMetadata: freezed == buildMetadata ? _self.buildMetadata : buildMetadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TreasuryBuildWithdrawal].
extension TreasuryBuildWithdrawalPatterns on TreasuryBuildWithdrawal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasuryBuildWithdrawal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasuryBuildWithdrawal value)  $default,){
final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasuryBuildWithdrawal value)?  $default,){
final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transferId, @JsonKey(fromJson: _readWithdrawalStatus)  TreasuryWithdrawalStatus status,  String unsignedTransaction,  String chain,  String unsignedTransactionEncoding,  Map<String, dynamic>? buildMetadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawal() when $default != null:
return $default(_that.transferId,_that.status,_that.unsignedTransaction,_that.chain,_that.unsignedTransactionEncoding,_that.buildMetadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transferId, @JsonKey(fromJson: _readWithdrawalStatus)  TreasuryWithdrawalStatus status,  String unsignedTransaction,  String chain,  String unsignedTransactionEncoding,  Map<String, dynamic>? buildMetadata)  $default,) {final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawal():
return $default(_that.transferId,_that.status,_that.unsignedTransaction,_that.chain,_that.unsignedTransactionEncoding,_that.buildMetadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transferId, @JsonKey(fromJson: _readWithdrawalStatus)  TreasuryWithdrawalStatus status,  String unsignedTransaction,  String chain,  String unsignedTransactionEncoding,  Map<String, dynamic>? buildMetadata)?  $default,) {final _that = this;
switch (_that) {
case _TreasuryBuildWithdrawal() when $default != null:
return $default(_that.transferId,_that.status,_that.unsignedTransaction,_that.chain,_that.unsignedTransactionEncoding,_that.buildMetadata);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _TreasuryBuildWithdrawal implements TreasuryBuildWithdrawal {
  const _TreasuryBuildWithdrawal({required this.transferId, @JsonKey(fromJson: _readWithdrawalStatus) required this.status, required this.unsignedTransaction, required this.chain, required this.unsignedTransactionEncoding, final  Map<String, dynamic>? buildMetadata}): _buildMetadata = buildMetadata;
  factory _TreasuryBuildWithdrawal.fromJson(Map<String, dynamic> json) => _$TreasuryBuildWithdrawalFromJson(json);

@override final  String transferId;
@override@JsonKey(fromJson: _readWithdrawalStatus) final  TreasuryWithdrawalStatus status;
@override final  String unsignedTransaction;
@override final  String chain;
@override final  String unsignedTransactionEncoding;
 final  Map<String, dynamic>? _buildMetadata;
@override Map<String, dynamic>? get buildMetadata {
  final value = _buildMetadata;
  if (value == null) return null;
  if (_buildMetadata is EqualUnmodifiableMapView) return _buildMetadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of TreasuryBuildWithdrawal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasuryBuildWithdrawalCopyWith<_TreasuryBuildWithdrawal> get copyWith => __$TreasuryBuildWithdrawalCopyWithImpl<_TreasuryBuildWithdrawal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasuryBuildWithdrawalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasuryBuildWithdrawal&&(identical(other.transferId, transferId) || other.transferId == transferId)&&(identical(other.status, status) || other.status == status)&&(identical(other.unsignedTransaction, unsignedTransaction) || other.unsignedTransaction == unsignedTransaction)&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.unsignedTransactionEncoding, unsignedTransactionEncoding) || other.unsignedTransactionEncoding == unsignedTransactionEncoding)&&const DeepCollectionEquality().equals(other._buildMetadata, _buildMetadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transferId,status,unsignedTransaction,chain,unsignedTransactionEncoding,const DeepCollectionEquality().hash(_buildMetadata));

@override
String toString() {
  return 'TreasuryBuildWithdrawal(transferId: $transferId, status: $status, unsignedTransaction: $unsignedTransaction, chain: $chain, unsignedTransactionEncoding: $unsignedTransactionEncoding, buildMetadata: $buildMetadata)';
}


}

/// @nodoc
abstract mixin class _$TreasuryBuildWithdrawalCopyWith<$Res> implements $TreasuryBuildWithdrawalCopyWith<$Res> {
  factory _$TreasuryBuildWithdrawalCopyWith(_TreasuryBuildWithdrawal value, $Res Function(_TreasuryBuildWithdrawal) _then) = __$TreasuryBuildWithdrawalCopyWithImpl;
@override @useResult
$Res call({
 String transferId,@JsonKey(fromJson: _readWithdrawalStatus) TreasuryWithdrawalStatus status, String unsignedTransaction, String chain, String unsignedTransactionEncoding, Map<String, dynamic>? buildMetadata
});




}
/// @nodoc
class __$TreasuryBuildWithdrawalCopyWithImpl<$Res>
    implements _$TreasuryBuildWithdrawalCopyWith<$Res> {
  __$TreasuryBuildWithdrawalCopyWithImpl(this._self, this._then);

  final _TreasuryBuildWithdrawal _self;
  final $Res Function(_TreasuryBuildWithdrawal) _then;

/// Create a copy of TreasuryBuildWithdrawal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transferId = null,Object? status = null,Object? unsignedTransaction = null,Object? chain = null,Object? unsignedTransactionEncoding = null,Object? buildMetadata = freezed,}) {
  return _then(_TreasuryBuildWithdrawal(
transferId: null == transferId ? _self.transferId : transferId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TreasuryWithdrawalStatus,unsignedTransaction: null == unsignedTransaction ? _self.unsignedTransaction : unsignedTransaction // ignore: cast_nullable_to_non_nullable
as String,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,unsignedTransactionEncoding: null == unsignedTransactionEncoding ? _self.unsignedTransactionEncoding : unsignedTransactionEncoding // ignore: cast_nullable_to_non_nullable
as String,buildMetadata: freezed == buildMetadata ? _self._buildMetadata : buildMetadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$TreasurySubmitWithdrawalRequest {

 String get transferId; String get signedTransaction; String get signedTransactionEncoding; Map<String, dynamic> get chainSpecific;
/// Create a copy of TreasurySubmitWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasurySubmitWithdrawalRequestCopyWith<TreasurySubmitWithdrawalRequest> get copyWith => _$TreasurySubmitWithdrawalRequestCopyWithImpl<TreasurySubmitWithdrawalRequest>(this as TreasurySubmitWithdrawalRequest, _$identity);

  /// Serializes this TreasurySubmitWithdrawalRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasurySubmitWithdrawalRequest&&(identical(other.transferId, transferId) || other.transferId == transferId)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.signedTransactionEncoding, signedTransactionEncoding) || other.signedTransactionEncoding == signedTransactionEncoding)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transferId,signedTransaction,signedTransactionEncoding,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'TreasurySubmitWithdrawalRequest(transferId: $transferId, signedTransaction: $signedTransaction, signedTransactionEncoding: $signedTransactionEncoding, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $TreasurySubmitWithdrawalRequestCopyWith<$Res>  {
  factory $TreasurySubmitWithdrawalRequestCopyWith(TreasurySubmitWithdrawalRequest value, $Res Function(TreasurySubmitWithdrawalRequest) _then) = _$TreasurySubmitWithdrawalRequestCopyWithImpl;
@useResult
$Res call({
 String transferId, String signedTransaction, String signedTransactionEncoding, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$TreasurySubmitWithdrawalRequestCopyWithImpl<$Res>
    implements $TreasurySubmitWithdrawalRequestCopyWith<$Res> {
  _$TreasurySubmitWithdrawalRequestCopyWithImpl(this._self, this._then);

  final TreasurySubmitWithdrawalRequest _self;
  final $Res Function(TreasurySubmitWithdrawalRequest) _then;

/// Create a copy of TreasurySubmitWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transferId = null,Object? signedTransaction = null,Object? signedTransactionEncoding = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
transferId: null == transferId ? _self.transferId : transferId // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,signedTransactionEncoding: null == signedTransactionEncoding ? _self.signedTransactionEncoding : signedTransactionEncoding // ignore: cast_nullable_to_non_nullable
as String,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [TreasurySubmitWithdrawalRequest].
extension TreasurySubmitWithdrawalRequestPatterns on TreasurySubmitWithdrawalRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasurySubmitWithdrawalRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawalRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasurySubmitWithdrawalRequest value)  $default,){
final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawalRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasurySubmitWithdrawalRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawalRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transferId,  String signedTransaction,  String signedTransactionEncoding,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawalRequest() when $default != null:
return $default(_that.transferId,_that.signedTransaction,_that.signedTransactionEncoding,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transferId,  String signedTransaction,  String signedTransactionEncoding,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawalRequest():
return $default(_that.transferId,_that.signedTransaction,_that.signedTransactionEncoding,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transferId,  String signedTransaction,  String signedTransactionEncoding,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawalRequest() when $default != null:
return $default(_that.transferId,_that.signedTransaction,_that.signedTransactionEncoding,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _TreasurySubmitWithdrawalRequest implements TreasurySubmitWithdrawalRequest {
  const _TreasurySubmitWithdrawalRequest({required this.transferId, required this.signedTransaction, required this.signedTransactionEncoding, final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _chainSpecific = chainSpecific;
  factory _TreasurySubmitWithdrawalRequest.fromJson(Map<String, dynamic> json) => _$TreasurySubmitWithdrawalRequestFromJson(json);

@override final  String transferId;
@override final  String signedTransaction;
@override final  String signedTransactionEncoding;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey() Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of TreasurySubmitWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasurySubmitWithdrawalRequestCopyWith<_TreasurySubmitWithdrawalRequest> get copyWith => __$TreasurySubmitWithdrawalRequestCopyWithImpl<_TreasurySubmitWithdrawalRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasurySubmitWithdrawalRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasurySubmitWithdrawalRequest&&(identical(other.transferId, transferId) || other.transferId == transferId)&&(identical(other.signedTransaction, signedTransaction) || other.signedTransaction == signedTransaction)&&(identical(other.signedTransactionEncoding, signedTransactionEncoding) || other.signedTransactionEncoding == signedTransactionEncoding)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transferId,signedTransaction,signedTransactionEncoding,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'TreasurySubmitWithdrawalRequest(transferId: $transferId, signedTransaction: $signedTransaction, signedTransactionEncoding: $signedTransactionEncoding, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$TreasurySubmitWithdrawalRequestCopyWith<$Res> implements $TreasurySubmitWithdrawalRequestCopyWith<$Res> {
  factory _$TreasurySubmitWithdrawalRequestCopyWith(_TreasurySubmitWithdrawalRequest value, $Res Function(_TreasurySubmitWithdrawalRequest) _then) = __$TreasurySubmitWithdrawalRequestCopyWithImpl;
@override @useResult
$Res call({
 String transferId, String signedTransaction, String signedTransactionEncoding, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$TreasurySubmitWithdrawalRequestCopyWithImpl<$Res>
    implements _$TreasurySubmitWithdrawalRequestCopyWith<$Res> {
  __$TreasurySubmitWithdrawalRequestCopyWithImpl(this._self, this._then);

  final _TreasurySubmitWithdrawalRequest _self;
  final $Res Function(_TreasurySubmitWithdrawalRequest) _then;

/// Create a copy of TreasurySubmitWithdrawalRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transferId = null,Object? signedTransaction = null,Object? signedTransactionEncoding = null,Object? chainSpecific = null,}) {
  return _then(_TreasurySubmitWithdrawalRequest(
transferId: null == transferId ? _self.transferId : transferId // ignore: cast_nullable_to_non_nullable
as String,signedTransaction: null == signedTransaction ? _self.signedTransaction : signedTransaction // ignore: cast_nullable_to_non_nullable
as String,signedTransactionEncoding: null == signedTransactionEncoding ? _self.signedTransactionEncoding : signedTransactionEncoding // ignore: cast_nullable_to_non_nullable
as String,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$TreasurySubmitWithdrawal {

 String get transferId;@JsonKey(fromJson: _readWithdrawalStatus) TreasuryWithdrawalStatus get status; String get chainTxHash; String get chain;@JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt) String? get submittedAt;
/// Create a copy of TreasurySubmitWithdrawal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TreasurySubmitWithdrawalCopyWith<TreasurySubmitWithdrawal> get copyWith => _$TreasurySubmitWithdrawalCopyWithImpl<TreasurySubmitWithdrawal>(this as TreasurySubmitWithdrawal, _$identity);

  /// Serializes this TreasurySubmitWithdrawal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TreasurySubmitWithdrawal&&(identical(other.transferId, transferId) || other.transferId == transferId)&&(identical(other.status, status) || other.status == status)&&(identical(other.chainTxHash, chainTxHash) || other.chainTxHash == chainTxHash)&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transferId,status,chainTxHash,chain,submittedAt);

@override
String toString() {
  return 'TreasurySubmitWithdrawal(transferId: $transferId, status: $status, chainTxHash: $chainTxHash, chain: $chain, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class $TreasurySubmitWithdrawalCopyWith<$Res>  {
  factory $TreasurySubmitWithdrawalCopyWith(TreasurySubmitWithdrawal value, $Res Function(TreasurySubmitWithdrawal) _then) = _$TreasurySubmitWithdrawalCopyWithImpl;
@useResult
$Res call({
 String transferId,@JsonKey(fromJson: _readWithdrawalStatus) TreasuryWithdrawalStatus status, String chainTxHash, String chain,@JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt) String? submittedAt
});




}
/// @nodoc
class _$TreasurySubmitWithdrawalCopyWithImpl<$Res>
    implements $TreasurySubmitWithdrawalCopyWith<$Res> {
  _$TreasurySubmitWithdrawalCopyWithImpl(this._self, this._then);

  final TreasurySubmitWithdrawal _self;
  final $Res Function(TreasurySubmitWithdrawal) _then;

/// Create a copy of TreasurySubmitWithdrawal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transferId = null,Object? status = null,Object? chainTxHash = null,Object? chain = null,Object? submittedAt = freezed,}) {
  return _then(_self.copyWith(
transferId: null == transferId ? _self.transferId : transferId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TreasuryWithdrawalStatus,chainTxHash: null == chainTxHash ? _self.chainTxHash : chainTxHash // ignore: cast_nullable_to_non_nullable
as String,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TreasurySubmitWithdrawal].
extension TreasurySubmitWithdrawalPatterns on TreasurySubmitWithdrawal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TreasurySubmitWithdrawal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TreasurySubmitWithdrawal value)  $default,){
final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TreasurySubmitWithdrawal value)?  $default,){
final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transferId, @JsonKey(fromJson: _readWithdrawalStatus)  TreasuryWithdrawalStatus status,  String chainTxHash,  String chain, @JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt)  String? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawal() when $default != null:
return $default(_that.transferId,_that.status,_that.chainTxHash,_that.chain,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transferId, @JsonKey(fromJson: _readWithdrawalStatus)  TreasuryWithdrawalStatus status,  String chainTxHash,  String chain, @JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt)  String? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawal():
return $default(_that.transferId,_that.status,_that.chainTxHash,_that.chain,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transferId, @JsonKey(fromJson: _readWithdrawalStatus)  TreasuryWithdrawalStatus status,  String chainTxHash,  String chain, @JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt)  String? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _TreasurySubmitWithdrawal() when $default != null:
return $default(_that.transferId,_that.status,_that.chainTxHash,_that.chain,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _TreasurySubmitWithdrawal implements TreasurySubmitWithdrawal {
  const _TreasurySubmitWithdrawal({required this.transferId, @JsonKey(fromJson: _readWithdrawalStatus) required this.status, required this.chainTxHash, required this.chain, @JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt) this.submittedAt});
  factory _TreasurySubmitWithdrawal.fromJson(Map<String, dynamic> json) => _$TreasurySubmitWithdrawalFromJson(json);

@override final  String transferId;
@override@JsonKey(fromJson: _readWithdrawalStatus) final  TreasuryWithdrawalStatus status;
@override final  String chainTxHash;
@override final  String chain;
@override@JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt) final  String? submittedAt;

/// Create a copy of TreasurySubmitWithdrawal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TreasurySubmitWithdrawalCopyWith<_TreasurySubmitWithdrawal> get copyWith => __$TreasurySubmitWithdrawalCopyWithImpl<_TreasurySubmitWithdrawal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TreasurySubmitWithdrawalToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TreasurySubmitWithdrawal&&(identical(other.transferId, transferId) || other.transferId == transferId)&&(identical(other.status, status) || other.status == status)&&(identical(other.chainTxHash, chainTxHash) || other.chainTxHash == chainTxHash)&&(identical(other.chain, chain) || other.chain == chain)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transferId,status,chainTxHash,chain,submittedAt);

@override
String toString() {
  return 'TreasurySubmitWithdrawal(transferId: $transferId, status: $status, chainTxHash: $chainTxHash, chain: $chain, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$TreasurySubmitWithdrawalCopyWith<$Res> implements $TreasurySubmitWithdrawalCopyWith<$Res> {
  factory _$TreasurySubmitWithdrawalCopyWith(_TreasurySubmitWithdrawal value, $Res Function(_TreasurySubmitWithdrawal) _then) = __$TreasurySubmitWithdrawalCopyWithImpl;
@override @useResult
$Res call({
 String transferId,@JsonKey(fromJson: _readWithdrawalStatus) TreasuryWithdrawalStatus status, String chainTxHash, String chain,@JsonKey(fromJson: _readSubmittedAt, toJson: _writeSubmittedAt) String? submittedAt
});




}
/// @nodoc
class __$TreasurySubmitWithdrawalCopyWithImpl<$Res>
    implements _$TreasurySubmitWithdrawalCopyWith<$Res> {
  __$TreasurySubmitWithdrawalCopyWithImpl(this._self, this._then);

  final _TreasurySubmitWithdrawal _self;
  final $Res Function(_TreasurySubmitWithdrawal) _then;

/// Create a copy of TreasurySubmitWithdrawal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transferId = null,Object? status = null,Object? chainTxHash = null,Object? chain = null,Object? submittedAt = freezed,}) {
  return _then(_TreasurySubmitWithdrawal(
transferId: null == transferId ? _self.transferId : transferId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TreasuryWithdrawalStatus,chainTxHash: null == chainTxHash ? _self.chainTxHash : chainTxHash // ignore: cast_nullable_to_non_nullable
as String,chain: null == chain ? _self.chain : chain // ignore: cast_nullable_to_non_nullable
as String,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
