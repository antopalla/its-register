import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/ruolo.dart';

part 'utente_request.freezed.dart';
part 'utente_request.g.dart';

/// DTO richiesta per la creazione o modifica di un utente (solo Admin).
/// I campi opzionali variano per ruolo:
/// - Studente: annoCorso, cf
/// - Docente: specializzazione
/// - TutorAz: aziendaId
@freezed
class UtenteRequest with _$UtenteRequest {
  const factory UtenteRequest({
    required String nome,
    required String cognome,
    required String email,
    required Ruolo ruolo,
    String? cf,
    String? telefono,
    /// Data di nascita in formato ISO 8601 date (YYYY-MM-DD)
    String? dataNascita,
    int? annoCorso,
    String? specializzazione,
    int? aziendaId,
  }) = _UtenteRequest;

  factory UtenteRequest.fromJson(Map<String, dynamic> json) =>
      _$UtenteRequestFromJson(json);
}
