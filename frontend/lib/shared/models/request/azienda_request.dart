import 'package:freezed_annotation/freezed_annotation.dart';

part 'azienda_request.freezed.dart';
part 'azienda_request.g.dart';

/// DTO richiesta per la creazione o modifica di un'azienda partner.
@freezed
class AziendaRequest with _$AziendaRequest {
  const factory AziendaRequest({
    required String ragioneSociale,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    String? piva,
  }) = _AziendaRequest;

  factory AziendaRequest.fromJson(Map<String, dynamic> json) =>
      _$AziendaRequestFromJson(json);
}
