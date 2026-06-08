import 'package:freezed_annotation/freezed_annotation.dart';

part 'documento_response.freezed.dart';
part 'documento_response.g.dart';

/// DTO risposta per un documento caricato (materiale didattico o chiusura modulo).
@freezed
class DocumentoResponse with _$DocumentoResponse {
  const factory DocumentoResponse({
    required int id,
    required String nome,
    required String mimeType,
    required int dimensione,
    required String stato,
    int? lezioneId,
    int? moduloId,
  }) = _DocumentoResponse;

  factory DocumentoResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentoResponseFromJson(json);
}
