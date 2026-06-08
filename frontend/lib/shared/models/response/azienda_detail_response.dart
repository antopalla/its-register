import 'package:freezed_annotation/freezed_annotation.dart';

part 'azienda_detail_response.freezed.dart';
part 'azienda_detail_response.g.dart';

/// DTO risposta per il dettaglio completo di un'azienda:
/// tutor aziendali associati e stage con dati studente.
@freezed
class AziendaDetailResponse with _$AziendaDetailResponse {
  const factory AziendaDetailResponse({
    required int id,
    required String ragioneSociale,
    String? pIva,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    @Default([]) List<TutorAziendaleInfo> tutorAziendali,
    @Default([]) List<StageInfo> stage,
  }) = _AziendaDetailResponse;

  factory AziendaDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$AziendaDetailResponseFromJson(json);
}

/// Informazioni essenziali di un tutor aziendale associato all'azienda.
@freezed
class TutorAziendaleInfo with _$TutorAziendaleInfo {
  const factory TutorAziendaleInfo({
    required int id,
    required String nome,
    required String cognome,
  }) = _TutorAziendaleInfo;

  factory TutorAziendaleInfo.fromJson(Map<String, dynamic> json) =>
      _$TutorAziendaleInfoFromJson(json);
}

/// Informazioni di uno stage con dati dello studente assegnato.
@freezed
class StageInfo with _$StageInfo {
  const factory StageInfo({
    required int id,
    required String stato,
    required String dataInizio,
    String? dataFine,
    int? oreTotali,
    int? tutorAziendaleId,
    required int studenteId,
    required String studenteNome,
    required String studenteCognome,
    int? annoCorso,
  }) = _StageInfo;

  factory StageInfo.fromJson(Map<String, dynamic> json) =>
      _$StageInfoFromJson(json);
}
