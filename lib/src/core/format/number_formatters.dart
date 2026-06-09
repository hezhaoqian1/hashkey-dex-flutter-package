import 'package:decimal/decimal.dart';

/// Shared number-format helpers for UI display.
final class DexNumberFormatters {
  const DexNumberFormatters._();

  /// Formats [value] with thousand separators.
  ///
  /// Example: `12345.678` with 2 digits => `12,345.68`.
  static String withThousands(
    Object value, {
    int fractionDigits = 2,
    bool trimTrailingZeros = false,
  }) {
    return _formatWithThousands(
      value,
      fractionDigits: fractionDigits,
      trimTrailingZeros: trimTrailingZeros,
      round: true,
    );
  }

  /// Formats [value] with thousand separators, truncating hidden decimals.
  static String withThousandsFloor(
    Object value, {
    int fractionDigits = 2,
    bool trimTrailingZeros = false,
  }) {
    return _formatWithThousands(
      value,
      fractionDigits: fractionDigits,
      trimTrailingZeros: trimTrailingZeros,
      round: false,
    );
  }

  static String _formatWithThousands(
    Object value, {
    required int fractionDigits,
    required bool trimTrailingZeros,
    required bool round,
  }) {
    final Decimal? decimalValue = _asDecimal(value);
    if (decimalValue == null) {
      return '0';
    }

    final int digits = fractionDigits < 0 ? 0 : fractionDigits;
    final bool isNegative = decimalValue < Decimal.zero;
    final Decimal absolute = isNegative ? -decimalValue : decimalValue;

    final ({String integer, String decimal}) formatted = round
        ? _roundToDigits(absolute.toString(), fractionDigits: digits)
        : _truncateToDigits(absolute.toString(), fractionDigits: digits);
    final String groupedInteger = _groupInteger(formatted.integer);

    if (digits == 0) {
      return isNegative ? '-$groupedInteger' : groupedInteger;
    }

    String decimal = formatted.decimal;
    if (trimTrailingZeros) {
      decimal = decimal.replaceFirst(RegExp(r'0+$'), '');
    }

    if (decimal.isEmpty) {
      return isNegative ? '-$groupedInteger' : groupedInteger;
    }

    final String number = '$groupedInteger.$decimal';
    return isNegative ? '-$number' : number;
  }

  static ({String integer, String decimal}) _truncateToDigits(
    String raw, {
    required int fractionDigits,
  }) {
    final List<String> parts = raw.split('.');
    final String integer = parts.first.isEmpty ? '0' : parts.first;
    final String fraction = parts.length > 1 ? parts[1] : '';
    if (fractionDigits == 0) {
      return (integer: integer, decimal: '');
    }
    if (fraction.length < fractionDigits) {
      return (
        integer: integer,
        decimal: fraction.padRight(fractionDigits, '0'),
      );
    }
    return (integer: integer, decimal: fraction.substring(0, fractionDigits));
  }

  static String usd(
    Object value, {
    int fractionDigits = 2,
    bool trimTrailingZeros = false,
  }) {
    final String formatted = withThousands(
      value,
      fractionDigits: fractionDigits,
      trimTrailingZeros: trimTrailingZeros,
    );
    return '\$$formatted';
  }

  static ({String integer, String decimal}) _roundToDigits(
    String raw, {
    required int fractionDigits,
  }) {
    final List<String> parts = raw.split('.');
    String integer = parts.first.isEmpty ? '0' : parts.first;
    String fraction = parts.length > 1 ? parts[1] : '';

    if (fractionDigits == 0) {
      if (fraction.isNotEmpty && int.parse(fraction[0]) >= 5) {
        integer = (BigInt.parse(integer) + BigInt.one).toString();
      }
      return (integer: integer, decimal: '');
    }

    if (fraction.length < fractionDigits) {
      return (
        integer: integer,
        decimal: fraction.padRight(fractionDigits, '0'),
      );
    }

    if (fraction.length == fractionDigits) {
      return (integer: integer, decimal: fraction);
    }

    final String keptFraction = fraction.substring(0, fractionDigits);
    final int nextDigit = int.parse(fraction[fractionDigits]);
    final String rawScaled = '$integer$keptFraction';
    BigInt scaled = BigInt.parse(rawScaled.isEmpty ? '0' : rawScaled);
    if (nextDigit >= 5) {
      scaled += BigInt.one;
    }

    final String scaledText = scaled.toString().padLeft(
      fractionDigits + 1,
      '0',
    );
    final String roundedInteger = scaledText.substring(
      0,
      scaledText.length - fractionDigits,
    );
    final String roundedFraction = scaledText.substring(
      scaledText.length - fractionDigits,
    );
    return (integer: roundedInteger, decimal: roundedFraction);
  }

  static Decimal? _asDecimal(Object value) {
    if (value is Decimal) {
      return value;
    }
    if (value is num) {
      if (!value.isFinite || value.isNaN) {
        return null;
      }
      return Decimal.tryParse(value.toString());
    }
    if (value is String) {
      final String normalized = value.trim();
      if (normalized.isEmpty) {
        return null;
      }
      return Decimal.tryParse(normalized);
    }
    return null;
  }

  static String _groupInteger(String raw) {
    return raw.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (Match _) => ',',
    );
  }
}
