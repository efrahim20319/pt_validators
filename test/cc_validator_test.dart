import 'package:pt_validators/pt_validators.dart';
import 'package:test/test.dart';

// CCs válidos calculados pelo algoritmo Luhn alfanumérico:
//   "000000000ZZ4" → sum=4+61+35+0*9=100, 100%10=0 ✓
//   "123456780ZZ0" → sum=0+61+35+0+8+5+6+1+4+6+2+2=130, 130%10=0 ✓

void main() {
  group('CCValidator - casos válidos', () {
    test('número de CC válido retorna null', () {
      expect(CCValidator.validate('000000000ZZ4'), isNull);
    });

    test('isValid retorna true para CC válido', () {
      expect(CCValidator.isValid('123456780ZZ0'), isTrue);
    });

    test('CC com espaços é normalizado e aceite', () {
      expect(CCValidator.validate('000 000 000 ZZ 4'), isNull);
    });

    test('CC com hífens é normalizado e aceite', () {
      expect(CCValidator.validate('000-000-000-ZZ-4'), isNull);
    });

    test('letras minúsculas são normalizadas para maiúsculas', () {
      expect(CCValidator.validate('000000000zz4'), isNull);
    });
  });

  group('CCValidator - formato', () {
    test('null retorna erro', () {
      expect(
        CCValidator.validate(null),
        'Insira o número do Cartão de Cidadão',
      );
    });

    test('vazio retorna erro', () {
      expect(
        CCValidator.validate(''),
        'Insira o número do Cartão de Cidadão',
      );
    });

    test('formato sem letras retorna erro', () {
      expect(
        CCValidator.validate('123456780044'),
        contains('Formato inválido'),
      );
    });

    test('letras a mais retorna erro', () {
      expect(
        CCValidator.validate('12345678ZZZZ4'),
        contains('Formato inválido'),
      );
    });

    test('curto demais retorna erro', () {
      expect(
        CCValidator.validate('12345678ZZ4'),
        contains('Formato inválido'),
      );
    });
  });

  group('CCValidator - checksum', () {
    test('checksum errado retorna erro', () {
      // "123456780ZZ0" é válido; "123456780ZZ1" tem soma=131 → inválido
      expect(CCValidator.validate('123456780ZZ1'), 'Número de CC inválido');
    });
  });
}