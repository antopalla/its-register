import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/response/message_response.dart';

part 'storico_response.freezed.dart';
part 'storico_response.g.dart';

/// DTO risposta per lo storico paginato dei messaggi chat.
/// Ricevuto su /user/queue/storico dopo una richiesta di recovery.
@freezed
class StoricoResponse with _$StoricoResponse {
  const factory StoricoResponse({
    required List<MessageResponse> messaggi,
  }) = _StoricoResponse;

  factory StoricoResponse.fromJson(Map<String, dynamic> json) =>
      _$StoricoResponseFromJson(json);
}
