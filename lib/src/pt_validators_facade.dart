import 'nif_validator.dart';
import 'cc_validator.dart';

/// Fachada unificada para todos os validadores portugueses.
class PTValidators {
  PTValidators._();

  /// Delega para NIFValidator.validate
  static String? validateNIF(String? value) => NIFValidator.validate(value);

  /// Delega para NIFValidator.isValid
  static bool isValidNIF(String nif) => NIFValidator.isValid(nif);

  /// Delega para CCValidator.validate
  static String? validateCC(String? value) => CCValidator.validate(value);

  /// Delega para CCValidator.isValid
  static bool isValidCC(String cc) => CCValidator.isValid(cc);
}