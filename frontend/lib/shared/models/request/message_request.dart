import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_request.freezed.dart';
part 'message_request.g.dart';

/// DTO per l'invio di un messaggio chat via STOMP (/app/chat.send).
@freezed
class MessageRequest with _$MessageRequest {
  const factory MessageRequest({
    required int conversazioneId,
    required String testo,
  }) = _MessageRequest;

  factory MessageRequest.fromJson(Map<String, dynamic> json) =>
      _$MessageRequestFromJson(json);
}
