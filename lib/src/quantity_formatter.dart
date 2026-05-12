/// Utility class for formatting numeric quantities and percentages.
///
/// All methods are static; this class cannot be instantiated.
///
/// ## Examples
///
/// ```dart
/// // Quantity
/// QuantityFormatter.format(10.12123123); // "10.12"
/// QuantityFormatter.format(10.0);        // "10"
/// QuantityFormatter.format(10.10);       // "10.1"
/// QuantityFormatter.format(0.0);         // "0"
/// QuantityFormatter.format(-3.5);        // "-3.5"
///
/// // Custom decimal places
/// QuantityFormatter.format(10.123456, maxDecimalPlaces: 4); // "10.1235"
///
/// // Percentage
/// QuantityFormatter.formatPercent(10.12123123); // "10.12%"
/// QuantityFormatter.formatPercent(10.0);        // "10%"
/// ```
final class QuantityFormatter {
  // ignore: avoid_unused_constructor_parameters
  const QuantityFormatter._();

  /// Formats [value] by rounding to at most [maxDecimalPlaces] decimal places
  /// and removing any trailing zeros (including the decimal point itself when
  /// the fractional part is zero).
  ///
  /// ### Parameters
  ///
  /// - [value] — the number to format.
  /// - [maxDecimalPlaces] — maximum digits after the decimal point
  ///   (defaults to `2`; must be ≥ 0).
  ///
  /// ### Examples
  ///
  /// ```dart
  /// QuantityFormatter.format(10.12123123);              // "10.12"
  /// QuantityFormatter.format(10.0);                     // "10"
  /// QuantityFormatter.format(10.10);                    // "10.1"
  /// QuantityFormatter.format(10.123456, maxDecimalPlaces: 4); // "10.1235"
  /// ```
  static String format(double value, {int maxDecimalPlaces = 2}) {
    assert(maxDecimalPlaces >= 0, 'maxDecimalPlaces must be >= 0');

    final String rounded = value.toStringAsFixed(maxDecimalPlaces);

    if (rounded.contains('.')) {
      // Remove trailing zeros after the decimal point.
      String trimmed = rounded.replaceAll(RegExp(r'0+$'), '');
      // Remove a lone decimal point left behind (e.g. "10.").
      trimmed = trimmed.replaceAll(RegExp(r'\.$'), '');
      return trimmed;
    }

    return rounded;
  }

  /// Formats [value] as a percentage string by appending the `%` symbol.
  ///
  /// Internally delegates to [format], so trailing zeros are always stripped.
  ///
  /// ### Parameters
  ///
  /// - [value] — the percentage value to format (e.g. pass `10.5` for 10.5%).
  /// - [maxDecimalPlaces] — maximum digits after the decimal point
  ///   (defaults to `2`; must be ≥ 0).
  ///
  /// ### Examples
  ///
  /// ```dart
  /// QuantityFormatter.formatPercent(10.12123123); // "10.12%"
  /// QuantityFormatter.formatPercent(10.0);        // "10%"
  /// QuantityFormatter.formatPercent(0.0);         // "0%"
  /// QuantityFormatter.formatPercent(-5.5);        // "-5.5%"
  /// ```
  static String formatPercent(double value, {int maxDecimalPlaces = 2}) {
    return '${format(value, maxDecimalPlaces: maxDecimalPlaces)}%';
  }
}
