// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_with_signature_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginWithSignatureRequest _$LoginWithSignatureRequestFromJson(
  Map<String, dynamic> json,
) => _LoginWithSignatureRequest(
  address: json['address'] as String?,
  msg: json['msg'] as String?,
  signature: json['signature'] as String?,
  registerId: json['register_id'] as String?,
  chain: json['chain'] as String,
);

Map<String, dynamic> _$LoginWithSignatureRequestToJson(
  _LoginWithSignatureRequest instance,
) => <String, dynamic>{
  'address': ?instance.address,
  'msg': ?instance.msg,
  'signature': ?instance.signature,
  'register_id': ?instance.registerId,
  'chain': instance.chain,
};
