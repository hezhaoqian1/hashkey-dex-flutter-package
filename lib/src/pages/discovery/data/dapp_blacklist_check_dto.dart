import 'package:freezed_annotation/freezed_annotation.dart';

part 'dapp_blacklist_check_dto.freezed.dart';
part 'dapp_blacklist_check_dto.g.dart';

bool? _dappBlacklistReadBool(Object? value) {
  if (value is bool) {
    return value;
  }
  if (value is num) {
    return value != 0;
  }
  if (value is String) {
    final String normalized = value.trim().toLowerCase();
    if (normalized == 'true' || normalized == '1') {
      return true;
    }
    if (normalized == 'false' || normalized == '0') {
      return false;
    }
  }
  return null;
}

String _dappBlacklistReadString(Object? value) {
  if (value is! String) {
    return '';
  }
  return value.trim();
}

@freezed
abstract class DappBlacklistCheckDto with _$DappBlacklistCheckDto {
  const factory DappBlacklistCheckDto({
    @JsonKey(name: 'is_blacklisted', fromJson: _dappBlacklistReadBool)
    bool? isBlacklisted,
    @JsonKey(name: 'matched_domain', fromJson: _dappBlacklistReadString)
    @Default('')
    String matchedDomain,
    @JsonKey(name: 'matched_name', fromJson: _dappBlacklistReadString)
    @Default('')
    String matchedName,
    @JsonKey(fromJson: _dappBlacklistReadString) @Default('') String reason,
  }) = _DappBlacklistCheckDto;

  factory DappBlacklistCheckDto.fromJson(Map<String, dynamic> json) =>
      _$DappBlacklistCheckDtoFromJson(json);
}
