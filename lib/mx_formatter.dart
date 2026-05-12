/// A Dart package for formatting quantities, percentages, and monetary values.
///
/// ## Classes
///
/// - `QuantityFormatter` — Rounds a number to a given number of decimal places
///   and strips trailing zeros.
/// - `MoneyFormatter` — Formats a monetary value with a thousand separator
///   (default: space) and strips trailing decimal zeros.
///
/// ## Extension
///
/// - `NumMXFormatterExtension` — Adds `.moneyFormat()`, `.qtyFormat()` and
///   `.percentFormat()` directly on every [num] value ([int] and [double]).
///
/// ## Quick start
///
/// ```dart
/// import 'package:mx_formatter/mx_formatter.dart';
///
/// // ── Static API ──────────────────────────────────────────────────────────
/// QuantityFormatter.format(10.12123123);   // "10.12"
/// QuantityFormatter.format(10.0);          // "10"
/// QuantityFormatter.formatPercent(10.0);   // "10%"
/// MoneyFormatter.format(102321121);        // "102 321 121"
/// MoneyFormatter.format(10321121.21);      // "10 321 121.21"
///
/// // ── Extension API (same results, shorter syntax) ─────────────────────────
/// 10.12123123.qtyFormat();                 // "10.12"
/// 10.0.qtyFormat();                        // "10"
/// 10.0.percentFormat();                    // "10%"
/// 102321121.moneyFormat();                 // "102 321 121"
/// 10321121.21.moneyFormat();               // "10 321 121.21"
/// 1000000.moneyFormat(thousandSeparator: ','); // "1,000,000"
/// ```
library mx_formatter;

export 'src/money_formatter.dart';
export 'src/num_extensions.dart';
export 'src/quantity_formatter.dart';
