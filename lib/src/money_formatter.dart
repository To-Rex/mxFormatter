/// Utility class for formatting monetary (and large numeric) values.
///
/// All methods are static; this class cannot be instantiated.
///
/// By default, groups of three digits in the integer part are separated by a
/// space character (`' '`), and the decimal separator is a full stop (`'.'`).
/// Both separators are configurable via named parameters.
///
/// ## Examples
///
/// ```dart
/// MoneyFormatter.format(102321121);    // "102 321 121"
/// MoneyFormatter.format(10321121.21);  // "10 321 121.21"
/// MoneyFormatter.format(1000.0);       // "1 000"
/// MoneyFormatter.format(999);          // "999"
/// MoneyFormatter.format(0);            // "0"
/// MoneyFormatter.format(-1500.5);      // "-1 500.5"
///
/// // Custom separators
/// MoneyFormatter.format(1000000, thousandSeparator: ','); // "1,000,000"
/// MoneyFormatter.format(1500.5, decimalSeparator: ',');   // "1 500,5"
/// ```
final class MoneyFormatter {
  // ignore: avoid_unused_constructor_parameters
  const MoneyFormatter._();

  /// Formats [value] as a monetary string.
  ///
  /// The integer part is grouped by [thousandSeparator] every three digits
  /// from the right. The fractional part is rounded to [maxDecimalPlaces]
  /// digits and trailing zeros are stripped; if the fractional part is zero
  /// after stripping, no decimal separator is included in the output.
  ///
  /// Negative values are prefixed with a minus sign (`'-'`).
  ///
  /// ### Parameters
  ///
  /// - [value] — the number to format.
  /// - [maxDecimalPlaces] — maximum digits after the decimal point
  ///   (defaults to `2`; must be ≥ 0).
  /// - [thousandSeparator] — string inserted between every group of three
  ///   integer digits (defaults to `' '` — a space).
  /// - [decimalSeparator] — string used between the integer and fractional
  ///   parts (defaults to `'.'`).
  ///
  /// ### Examples
  ///
  /// ```dart
  /// MoneyFormatter.format(102321121);           // "102 321 121"
  /// MoneyFormatter.format(10321121.21);         // "10 321 121.21"
  /// MoneyFormatter.format(1000);                // "1 000"
  /// MoneyFormatter.format(1500.5);              // "1 500.5"
  /// MoneyFormatter.format(-1500.5);             // "-1 500.5"
  /// MoneyFormatter.format(1000000,
  ///     thousandSeparator: ',');                // "1,000,000"
  /// ```
  static String format(
    double value, {
    int maxDecimalPlaces = 2,
    String thousandSeparator = ' ',
    String decimalSeparator = '.',
  }) {
    assert(maxDecimalPlaces >= 0, 'maxDecimalPlaces must be >= 0');

    final bool isNegative = value < 0;
    final double absValue = isNegative ? -value : value;

    // Round to the requested number of decimal places.
    final String raw = absValue.toStringAsFixed(maxDecimalPlaces);
    final List<String> parts = raw.split('.');

    final String integerPart = parts[0];
    final String decimalPart = parts.length > 1 ? parts[1] : '';

    // Add thousand separator to the integer part.
    final String formattedInteger = _applyThousandSeparator(
      integerPart,
      thousandSeparator,
    );

    // Strip trailing zeros from the fractional part.
    final String trimmedDecimal = decimalPart.replaceAll(RegExp(r'0+$'), '');

    final String result = trimmedDecimal.isEmpty
        ? formattedInteger
        : '$formattedInteger$decimalSeparator$trimmedDecimal';

    return isNegative ? '-$result' : result;
  }

  /// Inserts [separator] between every group of three digits (from the right).
  static String _applyThousandSeparator(String intStr, String separator) {
    final StringBuffer buffer = StringBuffer();
    final int length = intStr.length;

    for (int i = 0; i < length; i++) {
      final int posFromRight = length - i - 1;
      // Insert separator before every group of 3 digits (except the first).
      if (posFromRight > 0 && posFromRight % 3 == 0) {
        buffer.write(intStr[i]);
        buffer.write(separator);
      } else {
        buffer.write(intStr[i]);
      }
    }

    return buffer.toString();
  }
}
