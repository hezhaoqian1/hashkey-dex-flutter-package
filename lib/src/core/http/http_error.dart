import 'package:freezed_annotation/freezed_annotation.dart';

part 'http_error.freezed.dart';

@freezed
abstract class HttpError with _$HttpError {
  const HttpError._();

  const factory HttpError({required String message, int? code, Object? data}) =
      _HttpError;

  @override
  String toString() {
    final String codeText = code == null ? '' : ' (code: $code)';
    return 'HttpError$message$codeText';
  }
}
