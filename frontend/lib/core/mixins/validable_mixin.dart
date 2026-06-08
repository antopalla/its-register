/// Mixin per la validazione dei campi form nei ViewModel.
///
/// Aggiungere `with ValidableMixin` ai ViewModel dei form per centralizzare
/// la logica di validazione. Restituisce null se il valore è valido,
/// altrimenti una stringa con il messaggio di errore localizzato.
///
mixin ValidableMixin {
  /// Valida che il campo non sia vuoto o solo spazi.
  String? validateRequired(String? value, {String fieldName = 'Campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName è obbligatorio';
    }
    return null;
  }

  /// Valida formato email con regex base.
  String? validateEmail(String? value) {
    final required = validateRequired(value, fieldName: 'Email');
    if (required != null) return required;

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(value!)) {
      return 'Formato email non valido';
    }
    return null;
  }

  /// Valida la password: >= 8 caratteri, 1 maiuscola, 1 numero, 1 speciale.
  ///
  /// Requisiti allineati con la PRD frontend v3.0 (piano di sviluppo: >= 8).
  String? validatePassword(String? value) {
    final required = validateRequired(value, fieldName: 'Password');
    if (required != null) return required;

    if (value!.length < 8) {
      return 'La password deve contenere almeno 8 caratteri';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'La password deve contenere almeno una lettera maiuscola';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'La password deve contenere almeno un numero';
    }
    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(value)) {
      return 'La password deve contenere almeno un carattere speciale';
    }
    return null;
  }

  /// Valida il codice fiscale italiano (16 caratteri alfanumerici maiuscoli).
  String? validateCF(String? value) {
    if (value == null || value.isEmpty) return null; // CF opzionale

    final cfRegex = RegExp(r'^[A-Z0-9]{16}$');
    if (!cfRegex.hasMatch(value.toUpperCase())) {
      return 'Codice fiscale non valido (16 caratteri alfanumerici)';
    }
    return null;
  }

  /// Valida che le due password corrispondano (campo conferma).
  String? validatePasswordConfirm(String? value, String? original) {
    final required = validateRequired(value, fieldName: 'Conferma password');
    if (required != null) return required;

    if (value != original) {
      return 'Le password non corrispondono';
    }
    return null;
  }

  /// Valida che il valore sia un numero positivo nell'intervallo [min, max].
  String? validateRange(
    double? value, {
    required double min,
    required double max,
    String fieldName = 'Valore',
  }) {
    if (value == null) return '$fieldName è obbligatorio';
    if (value < min || value > max) {
      return '$fieldName deve essere tra $min e $max';
    }
    return null;
  }
}
