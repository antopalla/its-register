import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/tipo_destinatario.dart';

part 'circolare_destinatario_request.freezed.dart';
part 'circolare_destinatario_request.g.dart';

/// DTO per un singolo destinatario di una circolare.
/// Il backend risolve i destinatari finali eliminando i duplicati.
@freezed
class CircolareDestinatarioRequest with _$CircolareDestinatarioRequest {
  const factory CircolareDestinatarioRequest({
    required TipoDestinatario tipo,
    int? edizioneId,
    /// Stringa ruolo (es. 'STUDENTE') usata quando tipo = RUOLO.
    String? ruolo,
    int? utenteId,
  }) = _CircolareDestinatarioRequest;

  factory CircolareDestinatarioRequest.fromJson(Map<String, dynamic> json) =>
      _$CircolareDestinatarioRequestFromJson(json);
}
