import 'package:freezed_annotation/freezed_annotation.dart';

part 'storico_request.freezed.dart';
part 'storico_request.g.dart';

/// DTO per la richiesta dello storico messaggi via STOMP (/app/chat.storico).
/// Il server risponde su /user/queue/storico con i messaggi successivi all'id indicato.
@freezed
class StoricoRequest with _$StoricoRequest {
  const factory StoricoRequest({
    required int conversazioneId,
    /// ID dell'ultimo messaggio già in cache locale. Il server invia solo i successivi.
    required int ultimoMessaggioId,
  }) = _StoricoRequest;

  factory StoricoRequest.fromJson(Map<String, dynamic> json) =>
      _$StoricoRequestFromJson(json);
}
