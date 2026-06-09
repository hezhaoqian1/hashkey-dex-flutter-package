import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/result.dart';

void main() {
  test('Result maps success values', () {
    const Result<int> result = Success<int>(2);

    final Result<String> mapped = result.map((int value) {
      return 'v:$value';
    });

    expect(mapped, isA<Success<String>>());
    expect(
      mapped.when(
        success: (String value) => value,
        failure: (DexFailure failure) => failure.message,
      ),
      'v:2',
    );
  });

  test('Result preserves failure', () {
    const Result<int> result = Failure<int>(DexFailure('boom'));

    final Result<String> mapped = result.map((int value) {
      return 'v:$value';
    });

    expect(mapped, isA<Failure<String>>());
    expect(
      mapped.when(
        success: (String value) => value,
        failure: (DexFailure failure) => failure.message,
      ),
      'boom',
    );
  });
}
