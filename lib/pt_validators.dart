/// Validadores portugueses para NIF e Cartão de Cidadão.
///
/// Exemplo de uso:
/// ```dart
/// import 'package:pt_validators/pt_validators.dart';
///
/// final error = PTValidators.validateNIF('545259045');
/// if (error == null) print('NIF válido');
/// ```
library;

export 'src/nif_validator.dart';
export 'src/cc_validator.dart';
export 'src/pt_validators_facade.dart';