import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/utils/formatters.dart';

void main() {
  test('money in each currency, with its own decimals', () {
    String plain(String text) => text.replaceAll('\u00a0', ' ');
    expect(plain(Formatters.minor(123456)), r'R$ 1.234,56');
    expect(plain(Formatters.minor(4000, 'USD')), r'US$ 40,00');
    expect(plain(Formatters.minor(2550, 'EUR')), '€ 25,50');
    expect(plain(Formatters.minor(3900, 'JPY')), '¥ 3.900');
    expect(plain(Formatters.minor(39000, 'KRW')), '₩ 39.000');
    expect(plain(Formatters.minor(12340, 'KWD')), 'KWD 12,340');
    expect(plain(Formatters.currency(50.6, 'USD')), r'US$ 50,60');
  });
}
