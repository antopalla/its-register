import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/response/utente_ridotto_response.dart';

part 'conversazione_response.freezed.dart';
part 'conversazione_response.g.dart';

/// DTO risposta per una conversazione chat (DIRETTA o GRUPPO).
@freezed
class ConversazioneResponse with _$ConversazioneResponse {
  const factory ConversazioneResponse({
    required int id,
    required String tipo,
    String? nome,
    required String dataCreazione,
    String? ultimoMessaggioTimestamp,
    required int creatoId,
    required String creatoreUsername,
    required List<UtenteRidottoResponse> partecipanti,
  }) = _ConversazioneResponse;

  factory ConversazioneResponse.fromJson(Map<String, dynamic> json) =>
      _$ConversazioneResponseFromJson(json);
}
