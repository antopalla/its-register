import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/tipo_conversazione.dart';

part 'conversazione_request.freezed.dart';
part 'conversazione_request.g.dart';

/// DTO richiesta per la creazione di una conversazione chat.
@freezed
class ConversazioneRequest with _$ConversazioneRequest {
  const factory ConversazioneRequest({
    required TipoConversazione tipo,
    /// Nome del gruppo (obbligatorio se tipo = GRUPPO).
    String? nome,
    /// IDs dei partecipanti iniziali (opzionali, aggiunti dopo la creazione).
    List<int>? partecipantiIds,
  }) = _ConversazioneRequest;

  factory ConversazioneRequest.fromJson(Map<String, dynamic> json) =>
      _$ConversazioneRequestFromJson(json);
}
