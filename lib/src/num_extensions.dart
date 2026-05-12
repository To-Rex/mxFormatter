import 'money_formatter.dart';
import 'quantity_formatter.dart';

/// Extension methods on [num] (covers both [int] and [double]) that expose
/// the formatting utilities of `mx_formatter` as convenient call-site syntax.
///
/// Because [int] and [double] both extend [num], every numeric literal and
/// variable in Dart automatically gains these methods after importing the
/// `mx_formatter` package.
///
/// ## Examples
///
/// ```dart
/// // int literal
/// 102321121.moneyFormat();   // "102 321 121"
///
/// // double variable
/// final price = 10321121.21;
/// price.moneyFormat();       // "10 321 121.21"
///
/// // Quantity
/// 10.12123123.qtyFormat();   // "10.12"
/// 10.0.qtyFormat();          // "10"
///
/// // Percentage
/// 10.12123123.percentFormat(); // "10.12%"
/// 10.0.percentFormat();        // "10%"
/// ```
extension NumMXFormatterExtension on num {
  // ─── Money ───────────────────────────────────────────────────────────────

  /// Formats this number as a monetary string.
  ///
  /// Delegates to [MoneyFormatter.format]. Integer digits are grouped every
  /// three places from the right using [thousandSeparator] (default: `' '`).
  /// The fractional part is rounded to [maxDecimalPlaces] digits and trailing
  /// zeros are stripped.
  ///
  /// ### Parameters
  ///
  /// - [maxDecimalPlaces] — max digits after the decimal point (default: `2`).
  /// - [thousandSeparator] — separator between digit groups (default: `' '`).
  /// - [decimalSeparator] — separator between integer and fraction (default: `'.'`).
  ///
  /// ### Examples
  ///
  /// ```dart
  /// 102321121.moneyFormat();                           // "102 321 121"
  /// 10321121.21.moneyFormat();                         // "10 321 121.21"
  /// 1000000.moneyFormat(thousandSeparator: ',');       // "1,000,000"
  /// 1500.5.moneyFormat(decimalSeparator: ',');         // "1 500,5"
  /// ```
  String moneyFormat({
    int maxDecimalPlaces = 2,
    String thousandSeparator = ' ',
    String decimalSeparator = '.',
  }) {
    return MoneyFormatter.format(
      toDouble(),
      maxDecimalPlaces: maxDecimalPlaces,
      thousandSeparator: thousandSeparator,
      decimalSeparator: decimalSeparator,
    );
  }

  // ─── Quantity ─────────────────────────────────────────────────────────────

  /// Formats this number as a quantity string.
  ///
  /// Delegates to [QuantityFormatter.format]. Rounds to [maxDecimalPlaces]
  /// decimal digits and removes trailing zeros (including the decimal point
  /// when the fractional part is zero).
  ///
  /// ### Parameters
  ///
  /// - [maxDecimalPlaces] — max digits after the decimal point (default: `2`).
  ///
  /// ### Examples
  ///
  /// ```dart
  /// 10.12123123.qtyFormat();              // "10.12"
  /// 10.0.qtyFormat();                     // "10"
  /// 10.10.qtyFormat();                    // "10.1"
  /// 10.123456.qtyFormat(maxDecimalPlaces: 4); // "10.1235"
  /// ```
  String qtyFormat({int maxDecimalPlaces = 2}) {
    return QuantityFormatter.format(
      toDouble(),
      maxDecimalPlaces: maxDecimalPlaces,
    );
  }

  // ─── Percentage ───────────────────────────────────────────────────────────

  /// Formats this number as a percentage string.
  ///
  /// Delegates to [QuantityFormatter.formatPercent]. Equivalent to
  /// [qtyFormat] with a `%` character appended to the result.
  ///
  /// ### Parameters
  ///
  /// - [maxDecimalPlaces] — max digits after the decimal point (default: `2`).
  ///
  /// ### Examples
  ///
  /// ```dart
  /// 10.12123123.percentFormat(); // "10.12%"
  /// 10.0.percentFormat();        // "10%"
  /// 0.0.percentFormat();         // "0%"
  /// (-5.5).percentFormat();      // "-5.5%"
  /// ```
  String percentFormat({int maxDecimalPlaces = 2}) {
    return QuantityFormatter.formatPercent(
      toDouble(),
      maxDecimalPlaces: maxDecimalPlaces,
    );
  }
}
