import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/request/assenza_request.dart';

part 'firma_lezione_request.freezed.dart';
part 'firma_lezione_request.g.dart';

/// DTO richiesta per la firma di una lezione con le assenze degli studenti.
/// Solo gli studenti assenti vengono inclusi nella lista.
@freezed
class FirmaLezioneRequest with _$FirmaLezioneRequest {
  const factory FirmaLezioneRequest({
    required List<AssenzaRequest> assenze,
  }) = _FirmaLezioneRequest;

  factory FirmaLezioneRequest.fromJson(Map<String, dynamic> json) =>
      _$FirmaLezioneRequestFromJson(json);
}
