import 'package:freezed_annotation/freezed_annotation.dart';

part 'gate_valutazione_response.freezed.dart';
part 'gate_valutazione_response.g.dart';

/// DTO risposta per il gate di valutazione di un modulo/edizione.
/// Indica se il docente può aprire la scheda valutazione studente.
@freezed
class GateValutazioneResponse with _$GateValutazioneResponse {
  const factory GateValutazioneResponse({
    /// true se tutte le lezioni sono COMPLETATA e le ore completate >= oreRichieste.
    required bool sbloccata,

    /// Ore completate (somma delle durate delle lezioni COMPLETATA).
    required int oreCompletate,

    /// Ore totali richieste dal modulo.
    required int oreRichieste,
  }) = _GateValutazioneResponse;

  factory GateValutazioneResponse.fromJson(Map<String, dynamic> json) =>
      _$GateValutazioneResponseFromJson(json);
}
