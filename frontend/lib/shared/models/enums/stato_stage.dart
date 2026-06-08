import 'package:json_annotation/json_annotation.dart';

/// Stato del tirocinio aziendale (stage).
enum StatoStage {
  @JsonValue('ATTIVO')
  attivo,
  @JsonValue('COMPLETATO')
  completato,
  @JsonValue('INTERROTTO')
  interrotto,
}
