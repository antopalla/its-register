import 'package:freezed_annotation/freezed_annotation.dart';

part 'docente_modulo_request.freezed.dart';
part 'docente_modulo_request.g.dart';

/// DTO richiesta per associare un docente a un modulo di un'edizione con le ore assegnate.
@freezed
class DocenteModuloRequest with _$DocenteModuloRequest {
  const factory DocenteModuloRequest({
    required int docenteId,
    required int moduloId,
    required int oreAssegnate,
  }) = _DocenteModuloRequest;

  factory DocenteModuloRequest.fromJson(Map<String, dynamic> json) =>
      _$DocenteModuloRequestFromJson(json);
}
