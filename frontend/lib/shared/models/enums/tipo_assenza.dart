import 'package:json_annotation/json_annotation.dart';

/// Tipo di assenza registrabile su una lezione.
/// USCITA_ANT (non USCITA_ANTICIPATA): allineato al backend.
enum TipoAssenza {
  @JsonValue('ASSENZA')
  assenza,
  @JsonValue('RITARDO')
  ritardo,
  @JsonValue('USCITA_ANT')
  uscitaAnt,
}
