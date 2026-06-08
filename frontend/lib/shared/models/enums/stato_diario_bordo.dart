import 'package:json_annotation/json_annotation.dart';

/// Stato di una voce del diario di bordo compilata dallo studente.
/// BOZZA, INVIATO (automatico al submit), VALIDATO (dal tutor aziendale).
enum StatoDiarioBordo {
  @JsonValue('BOZZA')
  bozza,
  @JsonValue('INVIATO')
  inviato,
  @JsonValue('VALIDATO')
  validato,
}
