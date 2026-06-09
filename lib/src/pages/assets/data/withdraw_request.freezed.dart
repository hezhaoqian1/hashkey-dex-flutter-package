// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'withdraw_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DexWithdrawRequest {

 String get assetId; String get assetSymbol; String get chainKey; String? get tokenAddress; String get fromAddress; String get toAddress; Decimal get amount; String get amountText; int get assetDecimals; bool get isNative; Map<String, dynamic> get chainSpecific;
/// Create a copy of DexWithdrawRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DexWithdrawRequestCopyWith<DexWithdrawRequest> get copyWith => _$DexWithdrawRequestCopyWithImpl<DexWithdrawRequest>(this as DexWithdrawRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DexWithdrawRequest&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.assetSymbol, assetSymbol) || other.assetSymbol == assetSymbol)&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.fromAddress, fromAddress) || other.fromAddress == fromAddress)&&(identical(other.toAddress, toAddress) || other.toAddress == toAddress)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.assetDecimals, assetDecimals) || other.assetDecimals == assetDecimals)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&const DeepCollectionEquality().equals(other.chainSpecific, chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,assetId,assetSymbol,chainKey,tokenAddress,fromAddress,toAddress,amount,amountText,assetDecimals,isNative,const DeepCollectionEquality().hash(chainSpecific));

@override
String toString() {
  return 'DexWithdrawRequest(assetId: $assetId, assetSymbol: $assetSymbol, chainKey: $chainKey, tokenAddress: $tokenAddress, fromAddress: $fromAddress, toAddress: $toAddress, amount: $amount, amountText: $amountText, assetDecimals: $assetDecimals, isNative: $isNative, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class $DexWithdrawRequestCopyWith<$Res>  {
  factory $DexWithdrawRequestCopyWith(DexWithdrawRequest value, $Res Function(DexWithdrawRequest) _then) = _$DexWithdrawRequestCopyWithImpl;
@useResult
$Res call({
 String assetId, String assetSymbol, String chainKey, String? tokenAddress, String fromAddress, String toAddress, Decimal amount, String amountText, int assetDecimals, bool isNative, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class _$DexWithdrawRequestCopyWithImpl<$Res>
    implements $DexWithdrawRequestCopyWith<$Res> {
  _$DexWithdrawRequestCopyWithImpl(this._self, this._then);

  final DexWithdrawRequest _self;
  final $Res Function(DexWithdrawRequest) _then;

/// Create a copy of DexWithdrawRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assetId = null,Object? assetSymbol = null,Object? chainKey = null,Object? tokenAddress = freezed,Object? fromAddress = null,Object? toAddress = null,Object? amount = null,Object? amountText = null,Object? assetDecimals = null,Object? isNative = null,Object? chainSpecific = null,}) {
  return _then(_self.copyWith(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,assetSymbol: null == assetSymbol ? _self.assetSymbol : assetSymbol // ignore: cast_nullable_to_non_nullable
as String,chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,fromAddress: null == fromAddress ? _self.fromAddress : fromAddress // ignore: cast_nullable_to_non_nullable
as String,toAddress: null == toAddress ? _self.toAddress : toAddress // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,assetDecimals: null == assetDecimals ? _self.assetDecimals : assetDecimals // ignore: cast_nullable_to_non_nullable
as int,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,chainSpecific: null == chainSpecific ? _self.chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [DexWithdrawRequest].
extension DexWithdrawRequestPatterns on DexWithdrawRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DexWithdrawRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DexWithdrawRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DexWithdrawRequest value)  $default,){
final _that = this;
switch (_that) {
case _DexWithdrawRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DexWithdrawRequest value)?  $default,){
final _that = this;
switch (_that) {
case _DexWithdrawRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String assetId,  String assetSymbol,  String chainKey,  String? tokenAddress,  String fromAddress,  String toAddress,  Decimal amount,  String amountText,  int assetDecimals,  bool isNative,  Map<String, dynamic> chainSpecific)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DexWithdrawRequest() when $default != null:
return $default(_that.assetId,_that.assetSymbol,_that.chainKey,_that.tokenAddress,_that.fromAddress,_that.toAddress,_that.amount,_that.amountText,_that.assetDecimals,_that.isNative,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String assetId,  String assetSymbol,  String chainKey,  String? tokenAddress,  String fromAddress,  String toAddress,  Decimal amount,  String amountText,  int assetDecimals,  bool isNative,  Map<String, dynamic> chainSpecific)  $default,) {final _that = this;
switch (_that) {
case _DexWithdrawRequest():
return $default(_that.assetId,_that.assetSymbol,_that.chainKey,_that.tokenAddress,_that.fromAddress,_that.toAddress,_that.amount,_that.amountText,_that.assetDecimals,_that.isNative,_that.chainSpecific);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String assetId,  String assetSymbol,  String chainKey,  String? tokenAddress,  String fromAddress,  String toAddress,  Decimal amount,  String amountText,  int assetDecimals,  bool isNative,  Map<String, dynamic> chainSpecific)?  $default,) {final _that = this;
switch (_that) {
case _DexWithdrawRequest() when $default != null:
return $default(_that.assetId,_that.assetSymbol,_that.chainKey,_that.tokenAddress,_that.fromAddress,_that.toAddress,_that.amount,_that.amountText,_that.assetDecimals,_that.isNative,_that.chainSpecific);case _:
  return null;

}
}

}

/// @nodoc


class _DexWithdrawRequest implements DexWithdrawRequest {
  const _DexWithdrawRequest({required this.assetId, required this.assetSymbol, required this.chainKey, this.tokenAddress, required this.fromAddress, required this.toAddress, required this.amount, required this.amountText, required this.assetDecimals, required this.isNative, final  Map<String, dynamic> chainSpecific = const <String, dynamic>{}}): _chainSpecific = chainSpecific;
  

@override final  String assetId;
@override final  String assetSymbol;
@override final  String chainKey;
@override final  String? tokenAddress;
@override final  String fromAddress;
@override final  String toAddress;
@override final  Decimal amount;
@override final  String amountText;
@override final  int assetDecimals;
@override final  bool isNative;
 final  Map<String, dynamic> _chainSpecific;
@override@JsonKey() Map<String, dynamic> get chainSpecific {
  if (_chainSpecific is EqualUnmodifiableMapView) return _chainSpecific;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chainSpecific);
}


/// Create a copy of DexWithdrawRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DexWithdrawRequestCopyWith<_DexWithdrawRequest> get copyWith => __$DexWithdrawRequestCopyWithImpl<_DexWithdrawRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DexWithdrawRequest&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.assetSymbol, assetSymbol) || other.assetSymbol == assetSymbol)&&(identical(other.chainKey, chainKey) || other.chainKey == chainKey)&&(identical(other.tokenAddress, tokenAddress) || other.tokenAddress == tokenAddress)&&(identical(other.fromAddress, fromAddress) || other.fromAddress == fromAddress)&&(identical(other.toAddress, toAddress) || other.toAddress == toAddress)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.assetDecimals, assetDecimals) || other.assetDecimals == assetDecimals)&&(identical(other.isNative, isNative) || other.isNative == isNative)&&const DeepCollectionEquality().equals(other._chainSpecific, _chainSpecific));
}


@override
int get hashCode => Object.hash(runtimeType,assetId,assetSymbol,chainKey,tokenAddress,fromAddress,toAddress,amount,amountText,assetDecimals,isNative,const DeepCollectionEquality().hash(_chainSpecific));

@override
String toString() {
  return 'DexWithdrawRequest(assetId: $assetId, assetSymbol: $assetSymbol, chainKey: $chainKey, tokenAddress: $tokenAddress, fromAddress: $fromAddress, toAddress: $toAddress, amount: $amount, amountText: $amountText, assetDecimals: $assetDecimals, isNative: $isNative, chainSpecific: $chainSpecific)';
}


}

/// @nodoc
abstract mixin class _$DexWithdrawRequestCopyWith<$Res> implements $DexWithdrawRequestCopyWith<$Res> {
  factory _$DexWithdrawRequestCopyWith(_DexWithdrawRequest value, $Res Function(_DexWithdrawRequest) _then) = __$DexWithdrawRequestCopyWithImpl;
@override @useResult
$Res call({
 String assetId, String assetSymbol, String chainKey, String? tokenAddress, String fromAddress, String toAddress, Decimal amount, String amountText, int assetDecimals, bool isNative, Map<String, dynamic> chainSpecific
});




}
/// @nodoc
class __$DexWithdrawRequestCopyWithImpl<$Res>
    implements _$DexWithdrawRequestCopyWith<$Res> {
  __$DexWithdrawRequestCopyWithImpl(this._self, this._then);

  final _DexWithdrawRequest _self;
  final $Res Function(_DexWithdrawRequest) _then;

/// Create a copy of DexWithdrawRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? assetSymbol = null,Object? chainKey = null,Object? tokenAddress = freezed,Object? fromAddress = null,Object? toAddress = null,Object? amount = null,Object? amountText = null,Object? assetDecimals = null,Object? isNative = null,Object? chainSpecific = null,}) {
  return _then(_DexWithdrawRequest(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,assetSymbol: null == assetSymbol ? _self.assetSymbol : assetSymbol // ignore: cast_nullable_to_non_nullable
as String,chainKey: null == chainKey ? _self.chainKey : chainKey // ignore: cast_nullable_to_non_nullable
as String,tokenAddress: freezed == tokenAddress ? _self.tokenAddress : tokenAddress // ignore: cast_nullable_to_non_nullable
as String?,fromAddress: null == fromAddress ? _self.fromAddress : fromAddress // ignore: cast_nullable_to_non_nullable
as String,toAddress: null == toAddress ? _self.toAddress : toAddress // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,assetDecimals: null == assetDecimals ? _self.assetDecimals : assetDecimals // ignore: cast_nullable_to_non_nullable
as int,isNative: null == isNative ? _self.isNative : isNative // ignore: cast_nullable_to_non_nullable
as bool,chainSpecific: null == chainSpecific ? _self._chainSpecific : chainSpecific // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
