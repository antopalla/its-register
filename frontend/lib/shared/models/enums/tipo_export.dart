import 'package:json_annotation/json_annotation.dart';

/// Tipo di report esportabile dal pannello Admin.
/// Allineato al backend per la generazione automatica (Command pattern).
enum TipoExport {
  @JsonValue('PRESENZE_MENSILI')
  presenzeMensili,
  @JsonValue('RIEPILOGO_DOCENTI')
  riepilogoDocenti,
  @JsonValue('CALENDARIO')
  calendario,
}
