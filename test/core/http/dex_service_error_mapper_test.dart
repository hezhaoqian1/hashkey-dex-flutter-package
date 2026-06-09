import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/http/dex_service_error_mapper.dart';
import 'package:dex/src/core/http/http_error.dart';

void main() {
  test('maps KYT guard block code to user error', () {
    expect(
      dexServiceUserErrorForCode(2610),
      DexServiceUserError.kytGuardBlocked,
    );
  });

  test('does not map other KYT errors', () {
    expect(dexServiceUserErrorForCode(2601), isNull);
    expect(dexServiceUserErrorForCode(2609), isNull);
  });

  test('reads user error from HttpError', () {
    expect(
      dexServiceUserErrorForError(
        const HttpError(message: 'blocked', code: 2610),
      ),
      DexServiceUserError.kytGuardBlocked,
    );
  });

  test('reads user error from DioException HttpError source', () {
    expect(
      dexServiceUserErrorForError(
        DioException(
          requestOptions: RequestOptions(),
          error: const HttpError(message: 'blocked', code: 2610),
        ),
      ),
      DexServiceUserError.kytGuardBlocked,
    );
  });
}
