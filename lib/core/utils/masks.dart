import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class Masks {
  const Masks._();

  static final cpf = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {'#': RegExp(r'[0-9]')},
  );

  static final phone = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {'#': RegExp(r'[0-9]')},
  );

  static final cep = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {'#': RegExp(r'[0-9]')},
  );

  /// Uppercases and formats the old plate pattern (ABC-1234). Mercosul plates
  /// (ABC1D23) are kept without separators so both patterns can be typed.
  static const plate = PlateInputFormatter();
}

class PlateInputFormatter extends TextInputFormatter {
  const PlateInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final clean = newValue.text.replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toUpperCase();
    if (clean.length > 7) return oldValue;
    final hasDigitBeforeFifth = clean.length >= 4 && RegExp(r'[0-9]').hasMatch(clean[3]);
    final isOldPattern = hasDigitBeforeFifth && RegExp(r'^[A-Z]{3}[0-9]{4}$').hasMatch(clean);
    final text = isOldPattern
        ? '${clean.substring(0, 3)}-${clean.substring(3)}'
        : clean;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
