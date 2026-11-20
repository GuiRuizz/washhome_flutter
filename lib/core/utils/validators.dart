class Validators {
  const Validators._();

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Informe seu e-mail';
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(text)) return 'Informe um e-mail válido';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Informe sua senha';
    if (value.length < 6) return 'A senha deve ter pelo menos 6 caracteres';
    return null;
  }

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Informe seu nome';
    if (text.length < 3) return 'O nome deve ter pelo menos 3 caracteres';
    return null;
  }

  static String? phone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 11) return 'Informe um telefone válido';
    return null;
  }

  static String? required(String? value, [String label = 'campo']) {
    if (value == null || value.trim().isEmpty) return 'Informe o $label';
    return null;
  }

  /// Validates both old (ABC-1234) and Mercosul (ABC1D23) plates.
  static String? plate(String? value) {
    final text = (value ?? '').replaceAll(RegExp(r'[^A-Za-z0-9]'), '').toUpperCase();
    if (text.isEmpty) return 'Informe a placa';
    final oldPlate = RegExp(r'^[A-Z]{3}[0-9]{4}$');
    final mercosul = RegExp(r'^[A-Z]{3}[0-9][A-Z][0-9]{2}$');
    if (!oldPlate.hasMatch(text) && !mercosul.hasMatch(text)) {
      return 'Placa inválida (use ABC-1234 ou ABC1D23)';
    }
    return null;
  }

  static String? cpf(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length != 11) return 'Informe um CPF válido';
    if (RegExp(r'^(\d)\1{10}$').hasMatch(digits)) return 'Informe um CPF válido';
    if (!_checkCpfDigit(digits, 9) || !_checkCpfDigit(digits, 10)) {
      return 'Informe um CPF válido';
    }
    return null;
  }

  static bool _checkCpfDigit(String digits, int position) {
    var sum = 0;
    for (var i = 0; i < position; i++) {
      sum += int.parse(digits[i]) * (position + 1 - i);
    }
    final rest = sum % 11;
    final expected = rest < 2 ? 0 : 11 - rest;
    return expected == int.parse(digits[position]);
  }
}
