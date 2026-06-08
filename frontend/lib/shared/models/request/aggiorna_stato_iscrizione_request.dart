import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/stato_iscrizione.dart';

part 'aggiorna_stato_iscrizione_request.freezed.dart';
part 'aggiorna_stato_iscrizione_request.g.dart';

/// DTO richiesta per il cambio di stato di un'iscrizione (es. RITIRATO, COMPLETATO).
@freezed
class AggiornaStatoIscrizioneRequest with _$AggiornaStatoIscrizioneRequest {
  const factory AggiornaStatoIscrizioneRequest({
    required StatoIscrizione stato,
    String? motivoFine,
  }) = _AggiornaStatoIscrizioneRequest;

  factory AggiornaStatoIscrizioneRequest.fromJson(Map<String, dynamic> json) =>
      _$AggiornaStatoIscrizioneRequestFromJson(json);
}
