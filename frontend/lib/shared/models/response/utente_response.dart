import 'package:freezed_annotation/freezed_annotation.dart';

part 'utente_response.freezed.dart';
part 'utente_response.g.dart';

/// DTO risposta completa per un utente.
/// Usato nella lista utenti admin e per la scheda dettaglio studente.
///
/// Il campo ruolo è una stringa (non enum) per compatibilità con il backend.
/// Per confronti usare le costanti: `ruolo == 'STUDENTE'`.
@freezed
class UtenteResponse with _$UtenteResponse {
  const factory UtenteResponse({
    required int id,
    required String username,
    required String email,
    required String nome,
    required String cognome,
    required String ruolo,
    required bool attivo,
    required bool passwordDaModificare,
    required String dataCreazione,
    String? cf,
    String? telefono,
    String? dataNascita,
    int? annoCorso,
    String? specializzazione,
    int? aziendaId,
    String? aziendaNome,
    String? downloadUrl,
    double? oreAssenza,
  }) = _UtenteResponse;

  factory UtenteResponse.fromJson(Map<String, dynamic> json) =>
      _$UtenteResponseFromJson(json);
}
