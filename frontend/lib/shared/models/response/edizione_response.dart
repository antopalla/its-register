import 'package:freezed_annotation/freezed_annotation.dart';

part 'edizione_response.freezed.dart';
part 'edizione_response.g.dart';

/// DTO risposta per un'edizione del corso ITS.
@freezed
class EdizioneResponse with _$EdizioneResponse {
  const factory EdizioneResponse({
    required int id,
    required String nome,
    required String annoAccademico,
    required String stato,
    int? finanziamentoId,
    String? finanziamentoCodiceBando,
  }) = _EdizioneResponse;

  factory EdizioneResponse.fromJson(Map<String, dynamic> json) =>
      _$EdizioneResponseFromJson(json);
}
