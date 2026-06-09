// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dapp_blacklist_check_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DappBlacklistCheckDto _$DappBlacklistCheckDtoFromJson(
  Map<String, dynamic> json,
) => _DappBlacklistCheckDto(
  isBlacklisted: _dappBlacklistReadBool(json['is_blacklisted']),
  matchedDomain: json['matched_domain'] == null
      ? ''
      : _dappBlacklistReadString(json['matched_domain']),
  matchedName: json['matched_name'] == null
      ? ''
      : _dappBlacklistReadString(json['matched_name']),
  reason: json['reason'] == null
      ? ''
      : _dappBlacklistReadString(json['reason']),
);

Map<String, dynamic> _$DappBlacklistCheckDtoToJson(
  _DappBlacklistCheckDto instance,
) => <String, dynamic>{
  'is_blacklisted': instance.isBlacklisted,
  'matched_domain': instance.matchedDomain,
  'matched_name': instance.matchedName,
  'reason': instance.reason,
};
