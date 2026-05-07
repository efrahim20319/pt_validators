/// Validador de NIF português.
class NIFValidator {
  NIFValidator._();

  static const _validFirstDigits = {1, 2, 3, 5, 6, 7, 8, 9};

  /// Valida um NIF português.
  /// Retorna null se válido, ou uma String com a mensagem de erro.
  static String? validate(String? value) {
    if (value == null || value.isEmpty) return 'Insira o NIF';

    final nif = value.trim().replaceAll(' ', '');

    if (nif.length != 9) return 'O NIF deve ter 9 dígitos';
    if (!RegExp(r'^\d{9}$').hasMatch(nif)) {
      return 'O NIF deve conter apenas dígitos';
    }

    final firstDigit = int.parse(nif[0]);
    if (!_validFirstDigits.contains(firstDigit)) {
      return 'NIF inválido (tipo não reconhecido)';
    }

    const weights = [9, 8, 7, 6, 5, 4, 3, 2];
    var sum = 0;
    for (var i = 0; i < 8; i++) {
      sum += int.parse(nif[i]) * weights[i];
    }
    final remainder = sum % 11;
    final checkDigit = remainder < 2 ? 0 : 11 - remainder;

    if (checkDigit != int.parse(nif[8])) return 'NIF inválido';

    return null;
  }

  /// Retorna true se o NIF for válido.
  static bool isValid(String nif) => validate(nif) == null;
}