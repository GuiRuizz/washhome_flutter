import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/utils/validators.dart';

void main() {
  group('Validators.plate', () {
    test('aceita placa antiga e Mercosul', () {
      expect(Validators.plate('ABC-1234'), isNull);
      expect(Validators.plate('abc1d23'), isNull);
    });

    test('rejeita placas inválidas', () {
      expect(Validators.plate('AB-1234'), isNotNull);
      expect(Validators.plate('ABC-12A4'), isNotNull);
    });
  });

  group('Validators.cpf', () {
    test('aceita CPF válido', () {
      expect(Validators.cpf('529.982.247-25'), isNull);
    });

    test('rejeita CPF inválido', () {
      expect(Validators.cpf('111.111.111-11'), isNotNull);
      expect(Validators.cpf('529.982.247-26'), isNotNull);
    });
  });
}
