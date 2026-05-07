import 'package:pt_validators/pt_validators.dart';
import 'package:test/test.dart';

// NIFs válidos calculados pelo algoritmo:
//   123456789 → soma=156, resto=2, cd=9  ✓
//   200000004 → soma=18,  resto=7, cd=4  ✓
//   300000006 → soma=27,  resto=5, cd=6  ✓
//   545259045 → soma=193, resto=6, cd=5  ✓

void main() {
  group('NIFValidator - casos válidos', () {
    test('NIF de pessoa singular (começa com 1)', () {
      expect(NIFValidator.validate('123456789'), isNull);
    });

    test('NIF de pessoa singular (começa com 2)', () {
      expect(NIFValidator.validate('200000004'), isNull);
    });

    test('NIF de pessoa singular (começa com 3)', () {
      expect(NIFValidator.validate('300000006'), isNull);
    });

    test('NIF de pessoa colectiva (começa com 5)', () {
      expect(NIFValidator.validate('545259045'), isNull);
    });

    test('isValid retorna true para NIF válido', () {
      expect(NIFValidator.isValid('123456789'), isTrue);
    });
  });

  group('NIFValidator - formato', () {
    test('null retorna erro', () {
      expect(NIFValidator.validate(null), 'Insira o NIF');
    });

    test('vazio retorna erro', () {
      expect(NIFValidator.validate(''), 'Insira o NIF');
    });

    test('menos de 9 dígitos retorna erro', () {
      expect(NIFValidator.validate('12345678'), 'O NIF deve ter 9 dígitos');
    });

    test('mais de 9 dígitos retorna erro', () {
      expect(NIFValidator.validate('1234567890'), 'O NIF deve ter 9 dígitos');
    });

    test('contém letras retorna erro', () {
      expect(
        NIFValidator.validate('12345678A'),
        'O NIF deve conter apenas dígitos',
      );
    });

    test('contém espaços mas dígitos correctos → válido (normalização)', () {
      expect(NIFValidator.validate('1 2 3 4 5 6 7 8 9'), isNull);
    });
  });

  group('NIFValidator - primeiro dígito', () {
    test('começa com 0 → inválido', () {
      expect(
        NIFValidator.validate('012345670'),
        'NIF inválido (tipo não reconhecido)',
      );
    });

    test('começa com 4 → inválido', () {
      expect(
        NIFValidator.validate('412345670'),
        'NIF inválido (tipo não reconhecido)',
      );
    });

    test('começa com 4 mas não é 45 → inválido', () {
      expect(
        NIFValidator.validate('400000000'),
        'NIF inválido (tipo não reconhecido)',
      );
    });
  });

  group('NIFValidator - checksum', () {
    test('dígito de controlo errado → inválido', () {
      // 123456789 é válido; 123456788 tem cd errado
      expect(NIFValidator.validate('123456788'), 'NIF inválido');
    });

    test('todos os dígitos iguais (ex: 111111111) → inválido', () {
      // soma=44, 44%11=0 → cd=0, mas dígito=1 → inválido
      expect(NIFValidator.validate('111111111'), 'NIF inválido');
    });
  });
}