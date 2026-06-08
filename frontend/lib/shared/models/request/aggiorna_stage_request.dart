import 'package:freezed_annotation/freezed_annotation.dart';

part 'aggiorna_stage_request.freezed.dart';
part 'aggiorna_stage_request.g.dart';

/// DTO per la modifica di un stage: date, ore totali, tutor aziendale.
/// Non permette cambio di studente o azienda.
@freezed
class AggiornaStageRequest with _$AggiornaStageRequest {
  const factory AggiornaStageRequest({
    /// Data inizio in formato YYYY-MM-DD.
    required String dataInizio,

    /// Data fine in formato YYYY-MM-DD (opzionale).
    String? dataFine,
    int? oreTotali,
    int? tutorAziendaleId,
  }) = _AggiornaStageRequest;

  factory AggiornaStageRequest.fromJson(Map<String, dynamic> json) =>
      _$AggiornaStageRequestFromJson(json);
}
