import 'package:json_annotation/json_annotation.dart';

/// Stato del job di export asincrono.
///
/// Le transizioni sono: PENDING, RUNNING, DONE (o ERROR).
/// Il frontend riceve gli aggiornamenti tramite notifica push STOMP
/// su `/topic/export/{jobId}` anziché tramite polling HTTP periodico.
enum StatoExport {
  @JsonValue('PENDING')
  pending,
  @JsonValue('RUNNING')
  running,
  @JsonValue('DONE')
  done,
  @JsonValue('ERROR')
  error,
}
