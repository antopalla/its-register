import 'package:freezed_annotation/freezed_annotation.dart';

part 'iscrizione_edizione_response.freezed.dart';
part 'iscrizione_edizione_response.g.dart';

/// DTO risposta per l'iscrizione di uno studente a un'edizione.
/// Include lo storico completo: stato, date, motivazione ritiro/trasferimento.
@freezed
class IscrizioneEdizioneResponse with _$IscrizioneEdizioneResponse {
  const factory IscrizioneEdizioneResponse({
    required int id,
    required String stato,
    /// Data iscrizione in formato YYYY-MM-DD.
    required String dataIscrizione,
    /// Data fine in formato YYYY-MM-DD (null se ancora attiva).
    String? dataFine,
    String? motivoFine,
    required int studenteId,
    required String studenteNome,
    required String studenteCognome,
    required int edizioneId,
    required String edizioneNome,
  }) = _IscrizioneEdizioneResponse;

  factory IscrizioneEdizioneResponse.fromJson(Map<String, dynamic> json) =>
      _$IscrizioneEdizioneResponseFromJson(json);
}
