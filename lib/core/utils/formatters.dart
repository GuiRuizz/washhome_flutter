import 'package:intl/intl.dart';

class Formatters {
  const Formatters._();

  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: 'R\$ ',
    decimalDigits: 2,
  );

  static String currency(double value) => _currency.format(value);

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
