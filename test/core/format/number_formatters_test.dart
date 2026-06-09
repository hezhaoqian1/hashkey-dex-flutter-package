import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/core/format/number_formatters.dart';

void main() {
  group('DexNumberFormatters.withThousands', () {
    test('formats integers with thousand separators', () {
      expect(
        DexNumberFormatters.withThousands(1234567, fractionDigits: 0),
        '1,234,567',
      );
    });

    test('formats decimals with fixed precision', () {
      expect(
        DexNumberFormatters.withThousands(1234567.891, fractionDigits: 2),
        '1,234,567.89',
      );
    });

    test('supports trimming trailing zeros', () {
      expect(
        DexNumberFormatters.withThousands(
          1234.5000,
          fractionDigits: 4,
          trimTrailingZeros: true,
        ),
        '1,234.5',
      );
    });

    test('formats negative values', () {
      expect(
        DexNumberFormatters.withThousands(-9876543.21, fractionDigits: 2),
        '-9,876,543.21',
      );
    });
  });

  group('DexNumberFormatters.withThousandsFloor', () {
    test('truncates hidden decimals instead of rounding', () {
      expect(
        DexNumberFormatters.withThousandsFloor(
          '1.999999999',
          fractionDigits: 6,
        ),
        '1.999999',
      );
    });

    test('supports trimming trailing zeros after truncation', () {
      expect(
        DexNumberFormatters.withThousandsFloor(
          '0.010000999',
          fractionDigits: 6,
          trimTrailingZeros: true,
        ),
        '0.01',
      );
    });
  });

  test('DexNumberFormatters.usd prepends dollar sign', () {
    expect(DexNumberFormatters.usd(12345.67), '\$12,345.67');
  });
}
