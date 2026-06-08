import 'package:json_annotation/json_annotation.dart';

/// Tipo di conversazione nella chat.
/// DIRETTA = tra due utenti specifici.
/// GRUPPO = con nome e N partecipanti.
enum TipoConversazione {
  @JsonValue('DIRETTA')
  diretta,
  @JsonValue('GRUPPO')
  gruppo,
}
