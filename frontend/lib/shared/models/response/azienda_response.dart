import 'package:freezed_annotation/freezed_annotation.dart';

part 'azienda_response.freezed.dart';
part 'azienda_response.g.dart';

/// DTO risposta per un'azienda partner.
@freezed
class AziendaResponse with _$AziendaResponse {
  const factory AziendaResponse({
    required int id,
    required String ragioneSociale,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    String? piva,
  }) = _AziendaResponse;

  factory AziendaResponse.fromJson(Map<String, dynamic> json) =>
      _$AziendaResponseFromJson(json);
}
