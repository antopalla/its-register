import 'package:freezed_annotation/freezed_annotation.dart';

part 'partecipante_request.freezed.dart';
part 'partecipante_request.g.dart';

/// DTO richiesta per l'aggiunta di un partecipante a una conversazione esistente.
@freezed
class PartecipanteRequest with _$PartecipanteRequest {
  const factory PartecipanteRequest({
    required int utenteId,
  }) = _PartecipanteRequest;

  factory PartecipanteRequest.fromJson(Map<String, dynamic> json) =>
      _$PartecipanteRequestFromJson(json);
}
