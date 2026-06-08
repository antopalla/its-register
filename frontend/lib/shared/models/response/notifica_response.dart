import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifica_response.freezed.dart';
part 'notifica_response.g.dart';

/// DTO risposta per una notifica ricevuta via WebSocket o REST.
/// Factory constructor multipli per il pattern OOP overloading simulato.
@freezed
class NotificaResponse with _$NotificaResponse {
  const factory NotificaResponse({
    required int id,
    required String tipo,
    required String titolo,
    required String corpo,
    required String priorita,
    String? linkRiferimento,
    required bool letto,
    required String dataCreazione,
  }) = _NotificaResponse;

  factory NotificaResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificaResponseFromJson(json);
}
