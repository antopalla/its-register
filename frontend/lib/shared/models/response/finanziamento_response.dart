import 'package:freezed_annotation/freezed_annotation.dart';

part 'finanziamento_response.freezed.dart';
part 'finanziamento_response.g.dart';

/// DTO risposta per un finanziamento associato a un'edizione.
@freezed
class FinanziamentoResponse with _$FinanziamentoResponse {
  const factory FinanziamentoResponse({
    required int id,
    required String codiceBando,
    required int anno,
    double? importo,
    required String ente,
    String? descrizione,
  }) = _FinanziamentoResponse;

  factory FinanziamentoResponse.fromJson(Map<String, dynamic> json) =>
      _$FinanziamentoResponseFromJson(json);
}
