import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/tipo_voto.dart';

part 'voto_request.freezed.dart';
part 'voto_request.g.dart';

/// DTO richiesta per l'inserimento di un voto da parte del Docente.
@freezed
class VotoRequest with _$VotoRequest {
  const factory VotoRequest({
    required int studenteId,
    required int moduloId,
    /// Valore del voto in scala 0.0-10.0.
    required double valore,
    required TipoVoto tipo,
    String? note,
  }) = _VotoRequest;

  factory VotoRequest.fromJson(Map<String, dynamic> json) =>
      _$VotoRequestFromJson(json);
}
