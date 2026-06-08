import 'package:freezed_annotation/freezed_annotation.dart';

part 'docente_modulo_response.freezed.dart';
part 'docente_modulo_response.g.dart';

/// DTO risposta per l'associazione docente-modulo in un'edizione.
@freezed
class DocenteModuloResponse with _$DocenteModuloResponse {
  const factory DocenteModuloResponse({
    required int id,
    required int oreAssegnate,
    required int moduloOreTotali,
    required int docenteId,
    required String docenteNome,
    required String docenteCognome,
    required int moduloId,
    required String moduloNome,
    required int edizioneId,
    required String edizioneNome,
  }) = _DocenteModuloResponse;

  factory DocenteModuloResponse.fromJson(Map<String, dynamic> json) =>
      _$DocenteModuloResponseFromJson(json);
}
