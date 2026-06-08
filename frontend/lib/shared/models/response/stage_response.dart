import 'package:freezed_annotation/freezed_annotation.dart';

part 'stage_response.freezed.dart';
part 'stage_response.g.dart';

/// DTO risposta per uno stage aziendale.
/// Usato nella StageProgressCard e nel dettaglio stage del TutorAziendale.
@freezed
class StageResponse with _$StageResponse {
  const factory StageResponse({
    required int id,
    /// Data inizio in formato YYYY-MM-DD.
    required String dataInizio,
    /// Data fine in formato YYYY-MM-DD (null se ancora in corso).
    String? dataFine,
    int? oreTotali,
    required String stato,
    required int studenteId,
    required String studenteNome,
    required String studenteCognome,
    required int aziendaId,
    required String aziendaNome,
    int? tutorAziendaleId,
    String? tutorAziendaleNome,
    int? oreEffettuate,
  }) = _StageResponse;

  factory StageResponse.fromJson(Map<String, dynamic> json) =>
      _$StageResponseFromJson(json);
}
