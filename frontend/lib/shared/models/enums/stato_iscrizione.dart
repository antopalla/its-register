import 'package:json_annotation/json_annotation.dart';

/// Stato dell'iscrizione di uno studente a un'edizione.
enum StatoIscrizione {
  @JsonValue('ATTIVA')
  attiva,
  @JsonValue('RITIRATO')
  ritirato,
  @JsonValue('TRASFERITO')
  trasferito,
  @JsonValue('COMPLETATO')
  completato,
}
