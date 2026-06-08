import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_response.freezed.dart';
part 'message_response.g.dart';

/// DTO risposta per un messaggio chat ricevuto via WebSocket STOMP.
@freezed
class MessageResponse with _$MessageResponse {
  const factory MessageResponse({
    required int id,
    required int conversazioneId,
    required int mittenteId,
    required String mittenteUsername,
    required String testo,
    required String timestamp,
    required bool letto,
  }) = _MessageResponse;

  factory MessageResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageResponseFromJson(json);
}
