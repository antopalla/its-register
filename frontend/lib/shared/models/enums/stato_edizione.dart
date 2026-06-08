import 'package:json_annotation/json_annotation.dart';

/// Stato di un'edizione del corso ITS.
enum StatoEdizione {
  @JsonValue('ATTIVA')
  attiva,
  @JsonValue('CONCLUSA')
  conclusa,
  @JsonValue('ARCHIVIATA')
  archiviata,
}
