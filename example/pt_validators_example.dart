import 'package:pt_validators/pt_validators.dart';

void main() {
  // Validar NIF
  final nifError = PTValidators.validateNIF('545259045');
  print('NIF 545259045: ${nifError ?? 'válido'}');

  final invalidNif = PTValidators.validateNIF('123456780');
  print('NIF 123456780: ${invalidNif ?? 'válido'}');

  // Validar CC
  final ccError = PTValidators.validateCC('000000000ZZ4');
  print('CC 000000000ZZ4: ${ccError ?? 'válido'}');

  final invalidCc = PTValidators.validateCC('123456780ZZ1');
  print('CC 123456780ZZ1: ${invalidCc ?? 'válido'}');
}