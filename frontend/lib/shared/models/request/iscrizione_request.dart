import 'package:freezed_annotation/freezed_annotation.dart';

part 'iscrizione_request.freezed.dart';
part 'iscrizione_request.g.dart';

/// DTO richiesta per l'iscrizione di uno studente a un'edizione.
@freezed
class IscrizioneRequest with _$IscrizioneRequest {
  const factory IscrizioneRequest({
    required int studenteId,
  }) = _IscrizioneRequest;

  factory IscrizioneRequest.fromJson(Map<String, dynamic> json) =>
      _$IscrizioneRequestFromJson(json);
}
