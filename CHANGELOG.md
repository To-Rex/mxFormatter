# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-01-01

### Added
- `NumMXFormatterExtension` — extension on `num` that adds `.moneyFormat()`,
  `.qtyFormat()` and `.percentFormat()` directly to every `int` and `double`
  value, enabling a concise fluent call-site syntax:
  - `102321121.moneyFormat()` → `"102 321 121"`
  - `10.12123123.qtyFormat()` → `"10.12"`
  - `10.0.percentFormat()` → `"10%"`

---

### Added
- `QuantityFormatter.format()` — formats a `double` value by rounding to a
  maximum number of decimal places and removing trailing zeros.
  - `10.12123123` → `"10.12"`
  - `10.0` → `"10"`
- `QuantityFormatter.formatPercent()` — same as `format()` with a `%` suffix.
  - `10.12123123` → `"10.12%"`
  - `10.0` → `"10%"`
- `MoneyFormatter.format()` — formats a `double` as a monetary amount using
  space as the thousand separator and trimming trailing decimal zeros.
  - `102321121` → `"102 321 121"`
  - `10321121.21` → `"10 321 121.21"`
- Configurable `maxDecimalPlaces`, `thousandSeparator`, and `decimalSeparator`
  parameters on all formatters.
- Full null-safe, pure-Dart implementation — supports Android, iOS, Linux,
  macOS, Web, and Windows without any additional dependencies.
