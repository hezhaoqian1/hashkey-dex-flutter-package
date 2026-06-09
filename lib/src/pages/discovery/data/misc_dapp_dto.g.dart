// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'misc_dapp_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MiscDappDto _$MiscDappDtoFromJson(Map<String, dynamic> json) => _MiscDappDto(
  name: json['name'] == null ? '' : _miscDappReadString(json['name']),
  url: json['link'] == null ? '' : _miscDappReadString(json['link']),
  description: json['description'] == null
      ? ''
      : _miscDappReadString(json['description']),
  iconUrl: _miscDappReadNullableString(json['icon']),
);

Map<String, dynamic> _$MiscDappDtoToJson(_MiscDappDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'link': instance.url,
      'description': instance.description,
      'icon': instance.iconUrl,
    };
