import 'package:freezed_annotation/freezed_annotation.dart';

part 'misc_dapp_dto.freezed.dart';
part 'misc_dapp_dto.g.dart';

String _miscDappReadString(Object? value) {
  return _miscDappReadNullableString(value) ?? '';
}

String? _miscDappReadNullableString(Object? value) {
  if (value is! String) {
    return null;
  }
  final String normalized = value.trim();
  return normalized.isEmpty ? null : normalized;
}

@freezed
abstract class MiscDappDto with _$MiscDappDto {
  const factory MiscDappDto({
    @JsonKey(fromJson: _miscDappReadString) @Default('') String name,
    @JsonKey(name: 'link', fromJson: _miscDappReadString)
    @Default('')
    String url,
    @JsonKey(fromJson: _miscDappReadString) @Default('') String description,
    @JsonKey(name: 'icon', fromJson: _miscDappReadNullableString)
    String? iconUrl,
  }) = _MiscDappDto;

  factory MiscDappDto.fromJson(Map<String, dynamic> json) =>
      _$MiscDappDtoFromJson(json);
}
