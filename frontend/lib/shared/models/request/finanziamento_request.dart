import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/ente_finanziamento.dart';

part 'finanziamento_request.freezed.dart';
part 'finanziamento_request.g.dart';

/// DTO richiesta per la creazione o modifica di un finanziamento.
@freezed
class FinanziamentoRequest with _$FinanziamentoRequest {
  const factory FinanziamentoRequest({
    required String codiceBando,
    required int anno,
    double? importo,
    required EnteFinanziamento ente,
    String? descrizione,
  }) = _FinanziamentoRequest;

  factory FinanziamentoRequest.fromJson(Map<String, dynamic> json) =>
      _$FinanziamentoRequestFromJson(json);
}
