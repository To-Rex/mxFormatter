import 'package:mx_formatter/mx_formatter.dart';
import 'package:test/test.dart';

void main() {
  // ─── QuantityFormatter.format ──────────────────────────────────────────────

  group('QuantityFormatter.format', () {
    test('rounds long decimal to 2 places', () {
      expect(QuantityFormatter.format(10.12123123), '10.12');
    });

    test('strips trailing zeros (10.0 → "10")', () {
      expect(QuantityFormatter.format(10.0), '10');
    });

    test('keeps one significant decimal (10.10 → "10.1")', () {
      expect(QuantityFormatter.format(10.10), '10.1');
    });

    test('formats zero correctly', () {
      expect(QuantityFormatter.format(0.0), '0');
    });

    test('formats negative values', () {
      expect(QuantityFormatter.format(-10.5), '-10.5');
    });

    test('respects custom maxDecimalPlaces', () {
      expect(QuantityFormatter.format(10.123456, maxDecimalPlaces: 4), '10.1235');
    });

    test('formats large integers (no decimals needed)', () {
      expect(QuantityFormatter.format(99999.0), '99999');
    });

    test('maxDecimalPlaces: 0 returns integer string', () {
      expect(QuantityFormatter.format(10.7, maxDecimalPlaces: 0), '11');
    });
  });

  // ─── QuantityFormatter.formatPercent ──────────────────────────────────────

  group('QuantityFormatter.formatPercent', () {
    test('appends % and rounds', () {
      expect(QuantityFormatter.formatPercent(10.12123123), '10.12%');
    });

    test('strips trailing zeros and appends %', () {
      expect(QuantityFormatter.formatPercent(10.0), '10%');
    });

    test('formats zero percent', () {
      expect(QuantityFormatter.formatPercent(0.0), '0%');
    });

    test('formats negative percent', () {
      expect(QuantityFormatter.formatPercent(-5.5), '-5.5%');
    });
  });

  // ─── MoneyFormatter.format ────────────────────────────────────────────────

  group('MoneyFormatter.format', () {
    test('separates hundreds-millions with spaces', () {
      expect(MoneyFormatter.format(102321121), '102 321 121');
    });

    test('formats decimal amount with spaces', () {
      expect(MoneyFormatter.format(10321121.21), '10 321 121.21');
    });

    test('separates thousands', () {
      expect(MoneyFormatter.format(1000), '1 000');
    });

    test('separates millions', () {
      expect(MoneyFormatter.format(1000000), '1 000 000');
    });

    test('no separator for values below 1000', () {
      expect(MoneyFormatter.format(999), '999');
    });

    test('strips trailing decimal zeros (1000.0 → "1 000")', () {
      expect(MoneyFormatter.format(1000.0), '1 000');
    });

    test('keeps a single significant decimal digit', () {
      expect(MoneyFormatter.format(1500.5), '1 500.5');
    });

    test('formats negative amounts', () {
      expect(MoneyFormatter.format(-1500.5), '-1 500.5');
    });

    test('formats zero', () {
      expect(MoneyFormatter.format(0), '0');
    });

    test('uses custom thousandSeparator (comma)', () {
      expect(MoneyFormatter.format(1000000, thousandSeparator: ','), '1,000,000');
    });

    test('uses custom decimalSeparator (comma)', () {
      expect(MoneyFormatter.format(1500.5, decimalSeparator: ','), '1 500,5');
    });

    test('uses both custom separators', () {
      expect(
        MoneyFormatter.format(
          1234567.89,
          thousandSeparator: '.',
          decimalSeparator: ',',
        ),
        '1.234.567,89',
      );
    });
  });

  // ─── NumMXFormatterExtension ──────────────────────────────────────────────

  group('NumMXFormatterExtension.moneyFormat', () {
    test('works on int literal', () {
      expect(102321121.moneyFormat(), '102 321 121');
    });

    test('works on double literal', () {
      expect(10321121.21.moneyFormat(), '10 321 121.21');
    });

    test('works on int variable', () {
      const int amount = 1000000;
      expect(amount.moneyFormat(), '1 000 000');
    });

    test('works on double variable', () {
      const double price = 1500.5;
      expect(price.moneyFormat(), '1 500.5');
    });

    test('passes through custom thousandSeparator', () {
      expect(1000000.moneyFormat(thousandSeparator: ','), '1,000,000');
    });

    test('passes through custom decimalSeparator', () {
      expect(1500.5.moneyFormat(decimalSeparator: ','), '1 500,5');
    });

    test('passes through maxDecimalPlaces', () {
      expect(1500.5.moneyFormat(maxDecimalPlaces: 0), '1 501');
    });
  });

  group('NumMXFormatterExtension.qtyFormat', () {
    test('rounds and strips trailing zeros on double', () {
      expect(10.12123123.qtyFormat(), '10.12');
    });

    test('strips trailing zero (10.0 → "10")', () {
      expect(10.0.qtyFormat(), '10');
    });

    test('works on int', () {
      expect(10.qtyFormat(), '10');
    });

    test('passes through maxDecimalPlaces', () {
      expect(10.123456.qtyFormat(maxDecimalPlaces: 4), '10.1235');
    });
  });

  group('NumMXFormatterExtension.percentFormat', () {
    test('appends % to double', () {
      expect(10.12123123.percentFormat(), '10.12%');
    });

    test('strips trailing zero and appends %', () {
      expect(10.0.percentFormat(), '10%');
    });

    test('works on int', () {
      expect(50.percentFormat(), '50%');
    });

    test('formats negative percent via extension', () {
      expect((-5.5).percentFormat(), '-5.5%');
    });

    test('passes through maxDecimalPlaces', () {
      expect(10.123456.percentFormat(maxDecimalPlaces: 1), '10.1%');
    });
  });
}
