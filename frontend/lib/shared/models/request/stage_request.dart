import 'package:freezed_annotation/freezed_annotation.dart';

part 'stage_request.freezed.dart';
part 'stage_request.g.dart';

/// DTO richiesta per la creazione di uno stage aziendale (solo Admin).
@freezed
class StageRequest with _$StageRequest {
  const factory StageRequest({
    required int studenteId,
    required int aziendaId,
    int? tutorAziendaleId,
    /// Data inizio in formato YYYY-MM-DD.
    required String dataInizio,
    /// Data fine in formato YYYY-MM-DD (opzionale all'avvio).
    String? dataFine,
    int? oreTotali,
  }) = _StageRequest;

  factory StageRequest.fromJson(Map<String, dynamic> json) =>
      _$StageRequestFromJson(json);
}
