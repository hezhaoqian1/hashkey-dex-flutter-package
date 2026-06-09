import 'package:dio/dio.dart';

import 'http_error.dart';

const int dexServiceKytGuardBlockedCode = 2610;

enum DexServiceUserError { kytGuardBlocked }

/// Maps dex-service business error codes to user-safe error categories.
DexServiceUserError? dexServiceUserErrorForCode(int? code) {
  return switch (code) {
    dexServiceKytGuardBlockedCode => DexServiceUserError.kytGuardBlocked,
    _ => null,
  };
}

String? dexServiceFallbackMessageForCode(int? code) {
  final DexServiceUserError? error = dexServiceUserErrorForCode(code);
  if (error == null) {
    return null;
  }
  return switch (error) {
    DexServiceUserError.kytGuardBlocked =>
      'This address did not pass the security risk check. Transfers are not supported.',
  };
}

DexServiceUserError? dexServiceUserErrorForError(Object? error) {
  final int? code = switch (error) {
    HttpError(:final int? code) => code,
    DioException(error: final HttpError source) => source.code,
    _ => null,
  };
  return dexServiceUserErrorForCode(code);
}
