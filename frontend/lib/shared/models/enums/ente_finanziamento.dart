import 'package:json_annotation/json_annotation.dart';

/// Ente erogatore del finanziamento per un'edizione ITS.
enum EnteFinanziamento {
  @JsonValue('PNRR')
  pnrr,
  @JsonValue('FSE')
  fse,
  @JsonValue('REGIONE')
  regione,
  @JsonValue('ALTRO')
  altro,
}
