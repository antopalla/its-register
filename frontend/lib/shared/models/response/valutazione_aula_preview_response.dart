import 'package:freezed_annotation/freezed_annotation.dart';

part 'valutazione_aula_preview_response.freezed.dart';
part 'valutazione_aula_preview_response.g.dart';

/// Riga studente nella scheda valutazione aula.
/// votoInItinere e votoFinale sono null se non ancora inseriti.
@freezed
class StudenteValutazioneRow with _$StudenteValutazioneRow {
  const factory StudenteValutazioneRow({
    /// Identificativo univoco dello studente.
    required int studenteId,

    /// Nome dello studente.
    required String nome,

    /// Cognome dello studente.
    required String cognome,

    /// Voto in itinere del modulo; null se non ancora inserito.
    double? votoInItinere,

    /// Voto finale del modulo; null se non ancora inserito.
    double? votoFinale,

    /// Percentuale di presenze rispetto alle lezioni COMPLETATA del modulo/edizione.
    required double percentualePresenze,
  }) = _StudenteValutazioneRow;

  factory StudenteValutazioneRow.fromJson(Map<String, dynamic> json) =>
      _$StudenteValutazioneRowFromJson(json);
}

/// Riepilogo aggregato della classe: media voto finale e media presenze.
@freezed
class RiepilogoAula with _$RiepilogoAula {
  const factory RiepilogoAula({
    /// Media dei voti finali della classe; null se nessuno studente ha un voto FINALE.
    double? mediaVotoFinale,

    /// Media delle percentuali di presenza della classe; null se nessuno studente è iscritto ATTIVO.
    double? mediaPresenze,
  }) = _RiepilogoAula;

  factory RiepilogoAula.fromJson(Map<String, dynamic> json) =>
      _$RiepilogoAulaFromJson(json);
}

/// Risposta anteprima scheda valutazione aula.
/// Contiene le righe per studente e il riepilogo con le medie.
@freezed
class ValutazioneAulaPreviewResponse with _$ValutazioneAulaPreviewResponse {
  const factory ValutazioneAulaPreviewResponse({
    /// Lista delle righe per ogni studente iscritto ATTIVO nell'edizione.
    required List<StudenteValutazioneRow> rows,

    /// Riepilogo aggregato con le medie di classe.
    required RiepilogoAula riepilogo,
  }) = _ValutazioneAulaPreviewResponse;

  factory ValutazioneAulaPreviewResponse.fromJson(Map<String, dynamic> json) =>
      _$ValutazioneAulaPreviewResponseFromJson(json);
}
