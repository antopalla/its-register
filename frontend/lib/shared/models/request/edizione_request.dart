import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/stato_edizione.dart';

part 'edizione_request.freezed.dart';
part 'edizione_request.g.dart';

/// DTO richiesta per la creazione o modifica di un'edizione del corso.
@freezed
class EdizioneRequest with _$EdizioneRequest {
  const factory EdizioneRequest({
    required String nome,
    required String annoAccademico,
    required StatoEdizione stato,
    int? finanziamentoId,
  }) = _EdizioneRequest;

  factory EdizioneRequest.fromJson(Map<String, dynamic> json) =>
      _$EdizioneRequestFromJson(json);
}
