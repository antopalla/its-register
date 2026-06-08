import 'package:json_annotation/json_annotation.dart';

/// Tipo di destinatario per una circolare.
/// Usato da DestinatariPicker per la selezione nel form di creazione.
enum TipoDestinatario {
  @JsonValue('TUTTI')
  tutti,
  @JsonValue('EDIZIONE')
  edizione,
  @JsonValue('RUOLO')
  ruolo,
  @JsonValue('UTENTE')
  utente,
}
