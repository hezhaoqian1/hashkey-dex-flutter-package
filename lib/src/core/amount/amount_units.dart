import 'package:decimal/decimal.dart';

/// Shared decimal precision for token amount display and entry.
const int dexAmountPrecisionDecimalDigits = 8;

/// Converts human-readable token amounts and chain base units.
final class DexAmountUnits {
  DexAmountUnits._();

  static final RegExp _validAmountPattern = RegExp(r'^\d*(\.\d*)?$');

  /// Parses a human-readable amount into base units.
  ///
  /// Returns `null` when [rawAmount] is invalid or has too many decimals.
  static BigInt? parseAmountTextToBaseUnits(
    String rawAmount, {
    required int decimals,
  }) {
    final int normalizedDecimals = _normalizeDecimals(decimals);
    final String normalized = rawAmount.trim().replaceAll(',', '');
    if (normalized.isEmpty ||
        normalized == '.' ||
        !_validAmountPattern.hasMatch(normalized)) {
      return null;
    }

    final Decimal? value = Decimal.tryParse(normalized);
    if (value == null || value < Decimal.zero) {
      return null;
    }

    return decimalToBaseUnits(
      value,
      decimals: normalizedDecimals,
      allowTruncate: false,
    );
  }

  /// Converts a decimal amount to base units.
  ///
  /// Returns `null` when precision exceeds [decimals] and truncation is off.
  static BigInt? decimalToBaseUnits(
    Decimal value, {
    required int decimals,
    required bool allowTruncate,
  }) {
    final int normalizedDecimals = _normalizeDecimals(decimals);
    final String text = value.toString();
    final List<String> parts = text.split('.');
    final String integerPart = parts.first.isEmpty ? '0' : parts.first;
    String fractionPart = parts.length > 1 ? parts[1] : '';
    if (fractionPart.length > normalizedDecimals) {
      if (!allowTruncate) {
        return null;
      }
      fractionPart = fractionPart.substring(0, normalizedDecimals);
    }

    final String digits =
        '$integerPart'
        '${fractionPart.padRight(normalizedDecimals, '0')}';
    if (digits.isEmpty) {
      return BigInt.zero;
    }
    return BigInt.parse(digits);
  }

  /// Converts base units to a decimal string suitable for text input.
  static String baseUnitsToText(BigInt value, {required int decimals}) {
    final int normalizedDecimals = _normalizeDecimals(decimals);
    if (value == BigInt.zero) {
      return '0';
    }

    final bool isNegative = value.isNegative;
    final BigInt absolute = value.abs();
    final String digits = absolute.toString().padLeft(
      normalizedDecimals + 1,
      '0',
    );

    final String integer = normalizedDecimals == 0
        ? digits
        : digits.substring(0, digits.length - normalizedDecimals);
    if (normalizedDecimals == 0) {
      return isNegative ? '-$integer' : integer;
    }

    String fraction = digits.substring(digits.length - normalizedDecimals);
    fraction = fraction.replaceFirst(RegExp(r'0+$'), '');
    final String text = fraction.isEmpty ? integer : '$integer.$fraction';
    return isNegative ? '-$text' : text;
  }

  /// Converts base units to a [Decimal] for precise UI math.
  static Decimal baseUnitsToDecimal(BigInt value, {required int decimals}) {
    return Decimal.parse(
      baseUnitsToText(value, decimals: _normalizeDecimals(decimals)),
    );
  }

  static int _normalizeDecimals(int decimals) {
    if (decimals <= 0) {
      return 0;
    }
    if (decimals > 30) {
      return 30;
    }
    return decimals;
  }
}
