import 'package:json_annotation/json_annotation.dart';

/// Tipo di documento di chiusura modulo generato dal backend (Template Method pattern).
enum TipoDocumento {
  @JsonValue('DICHIARAZIONE')
  dichiarazione,
  @JsonValue('PROGRAMMA_DIDATTICO')
  programmaDidattico,
  @JsonValue('VALUTAZIONE_AULA')
  valutazioneAula,
}
