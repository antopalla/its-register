import 'package:json_annotation/json_annotation.dart';

/// Ruolo utente nel sistema ITS Register.
/// Valori allineati all'enum Java Ruolo del backend.
enum Ruolo {
  @JsonValue('ADMIN')
  admin,
  @JsonValue('TUTOR')
  tutor,
  @JsonValue('TUTOR_AZ')
  /// Tutor Aziendale: supervisore esterno assegnato a uno stage.
  tutorAz,
  @JsonValue('DOCENTE')
  docente,
  @JsonValue('STUDENTE')
  studente,
}
