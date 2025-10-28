import '../utils/constants.dart';

class ValidationUtils {
  // Validar email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return AppConstants.errorEmailInvalido;
    }

    return null;
  }

  // Validar contraseña
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }

    if (value.length < AppConstants.minPasswordLength) {
      return AppConstants.errorPasswordCorta;
    }

    if (value.length > AppConstants.maxPasswordLength) {
      return AppConstants.errorPasswordLarga;
    }

    return null;
  }

  // Validar confirmación de contraseña
  static String? validatePasswordConfirmation(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }

    if (value != password) {
      return AppConstants.errorPasswordNoCoinciden;
    }

    return null;
  }

  // Validar nombre
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }

    if (value.length < AppConstants.minNameLength) {
      return AppConstants.errorNombreCorto;
    }

    if (value.length > AppConstants.maxNameLength) {
      return AppConstants.errorNombreLargo;
    }

    // Solo letras y espacios
    final nameRegex = RegExp(r'^[a-zA-ZÀ-ſ\s]+$');
    if (!nameRegex.hasMatch(value)) {
      return AppConstants.errorNombreInvalido;
    }

    return null;
  }

  // Validar campo requerido
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }
    return null;
  }

  // Validar CI
  static String? validateCI(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }

    // Solo números
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'El CI solo puede contener números';
    }

    if (value.length < AppConstants.minCiLength ||
        value.length > AppConstants.maxCiLength) {
      return AppConstants.errorCiInvalido;
    }

    return null;
  }

  // Validar contacto de emergencia
  static String? validateEmergencyContact(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.errorCampoRequerido;
    }

    // Solo números
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'El contacto solo puede contener números';
    }

    if (value.length > AppConstants.maxContactLength) {
      return AppConstants.errorContactoInvalido;
    }

    return null;
  }
}
