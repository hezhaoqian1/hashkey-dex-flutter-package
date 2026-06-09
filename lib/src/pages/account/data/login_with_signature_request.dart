import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_with_signature_request.freezed.dart';
part 'login_with_signature_request.g.dart';

@freezed
abstract class LoginWithSignatureRequest with _$LoginWithSignatureRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
  const factory LoginWithSignatureRequest({
    String? address,
    String? msg,
    String? signature,
    String? registerId,
    required String chain,
  }) = _LoginWithSignatureRequest;

  factory LoginWithSignatureRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginWithSignatureRequestFromJson(json);

  const LoginWithSignatureRequest._();
}
