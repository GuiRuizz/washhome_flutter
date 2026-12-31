import 'dart:math';

import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  // ISO 4217, the same table as the API: every other currency has 2 decimals.
  static const _noDecimals = {
    'BIF', 'CLP', 'DJF', 'GNF', 'ISK', 'JPY', 'KMF', 'KRW', 'PYG', 'RWF', 'UGX', 'VND', 'VUV', 'XAF', 'XOF', 'XPF', //
  };
  static const _threeDecimals = {'BHD', 'IQD', 'JOD', 'KWD', 'LYD', 'OMR', 'TND'};
  static const _symbols = {'BRL': 'R\$', 'USD': 'US\$', 'EUR': '€', 'GBP': '£', 'JPY': '¥', 'KRW': '₩'};
  static final _currencies = <String, NumberFormat>{};

  static int currencyDecimals(String currency) =>
      _noDecimals.contains(currency) ? 0 : (_threeDecimals.contains(currency) ? 3 : 2);

  /// A value in major units ("40.0" dollars).
  static String currency(double value, [String currency = 'BRL']) => (_currencies[currency] ??= NumberFormat.currency(
        locale: 'pt_BR',
        symbol: _symbols[currency] ?? currency,
        decimalDigits: currencyDecimals(currency),
      ))
          .format(value);

  /// A value in the currency's minor unit (cents; whole yens).
  static String minor(int value, [String currency = 'BRL']) =>
      Formatters.currency(value / pow(10, currencyDecimals(currency)), currency);

  static String date(DateTime date) => DateFormat('dd/MM/yyyy', 'pt_BR').format(date.toLocal());

  static String dateLong(DateTime date) =>
      DateFormat('EEEE, d \'de\' MMMM', 'pt_BR').format(date.toLocal());

  static String time(DateTime date) => DateFormat('HH:mm', 'pt_BR').format(date.toLocal());

  static String dateTime(DateTime value) => '${date(value)} às ${time(value)}';

  static String initials(String name) => name
      .trim()
      .split(RegExp(r'\s+'))
      .take(2)
      .map((part) => part.isEmpty ? '' : part[0].toUpperCase())
      .join();
}
