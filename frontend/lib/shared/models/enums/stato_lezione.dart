import 'package:json_annotation/json_annotation.dart';

/// Stato di avanzamento di una lezione (State pattern backend).
/// PIANIFICATA, IN_CORSO, COMPLETATA.
enum StatoLezione {
  @JsonValue('PIANIFICATA')
  pianificata,
  @JsonValue('IN_CORSO')
  inCorso,
  @JsonValue('COMPLETATA')
  completata;

  /// Parsa la stringa backend ('PIANIFICATA', 'IN_CORSO', 'COMPLETATA').
  static StatoLezione fromString(String s) {
    switch (s.toUpperCase()) {
      case 'IN_CORSO':
        return StatoLezione.inCorso;
      case 'COMPLETATA':
        return StatoLezione.completata;
      default:
        return StatoLezione.pianificata;
    }
  }
}
