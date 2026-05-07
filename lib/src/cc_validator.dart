/// Validador do Cartão de Cidadão português.
class CCValidator {
  CCValidator._();

  static final _formatRegex = RegExp(r'^\d{9}[A-Z]{2}\d$');

  /// Valida o número do Cartão de Cidadão português.
  /// Retorna null se válido, ou uma String com a mensagem de erro.
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Insira o número do Cartão de Cidadão';
    }

    final cc = value.trim().replaceAll(' ', '').replaceAll('-', '').toUpperCase();

    if (!_formatRegex.hasMatch(cc)) {
      return 'Formato inválido. Esperado: 8 dígitos + dígito de controlo + 2 letras + versão';
    }

    var sum = 0;
    var alternate = false;
    for (var i = cc.length - 1; i >= 0; i--) {
      final char = cc[i];
      var charValue = char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57
          ? char.codeUnitAt(0) - 48
          : char.codeUnitAt(0) - 55; // 'A' = 65, 65 - 55 = 10
      if (alternate) {
        charValue *= 2;
        if (charValue > 9) charValue -= 9;
      }
      sum += charValue;
      alternate = !alternate;
    }

    if (sum % 10 != 0) return 'Número de CC inválido';

    return null;
  }

  /// Retorna true se o número de CC for válido.
  static bool isValid(String cc) => validate(cc) == null;
}