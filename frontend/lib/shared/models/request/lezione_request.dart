import 'package:freezed_annotation/freezed_annotation.dart';

part 'lezione_request.freezed.dart';
part 'lezione_request.g.dart';

/// DTO richiesta per la creazione o modifica di una lezione.
@freezed
class LezioneRequest with _$LezioneRequest {
  const factory LezioneRequest({
    required int moduloId,
    required int edizioneId,
    /// Data lezione in formato YYYY-MM-DD.
    required String data,
    /// Orario inizio in formato HH:mm (es. '09:00').
    required String orarioInizio,
    /// Orario fine in formato HH:mm (es. '11:00').
    required String orarioFine,
    required String argomento,
    String? esercizi,
  }) = _LezioneRequest;

  factory LezioneRequest.fromJson(Map<String, dynamic> json) =>
      _$LezioneRequestFromJson(json);
}
