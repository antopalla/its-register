import 'package:freezed_annotation/freezed_annotation.dart';

part 'utente_ridotto_response.freezed.dart';
part 'utente_ridotto_response.g.dart';

/// DTO risposta ridotta per un utente, usata in liste partecipanti chat
/// e in riferimenti embedded nei response più complessi.
@freezed
class UtenteRidottoResponse with _$UtenteRidottoResponse {
  const factory UtenteRidottoResponse({
    required int id,
    required String username,
    required String nome,
    required String cognome,
    required String ruolo,
  }) = _UtenteRidottoResponse;

  factory UtenteRidottoResponse.fromJson(Map<String, dynamic> json) =>
      _$UtenteRidottoResponseFromJson(json);
}
