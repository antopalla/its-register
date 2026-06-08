import 'package:freezed_annotation/freezed_annotation.dart';

part 'voto_response.freezed.dart';
part 'voto_response.g.dart';

/// DTO risposta per un voto pubblicato dal docente.
@freezed
class VotoResponse with _$VotoResponse {
  const factory VotoResponse({
    required int id,
    required double valore,
    required String tipo,
    /// Data voto in formato YYYY-MM-DD.
    required String data,
    String? note,
    required int studenteId,
    required String studenteNome,
    required String studenteCognome,
    required int moduloId,
    required String moduloNome,
  }) = _VotoResponse;

  factory VotoResponse.fromJson(Map<String, dynamic> json) =>
      _$VotoResponseFromJson(json);
}
