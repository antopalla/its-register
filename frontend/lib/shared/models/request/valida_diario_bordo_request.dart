import 'package:freezed_annotation/freezed_annotation.dart';

part 'valida_diario_bordo_request.freezed.dart';
part 'valida_diario_bordo_request.g.dart';

/// DTO richiesta per la validazione di una voce diario da parte del TutorAziendale.
@freezed
class ValidaDiarioBordoRequest with _$ValidaDiarioBordoRequest {
  const factory ValidaDiarioBordoRequest({
    String? osservazioni,
  }) = _ValidaDiarioBordoRequest;

  factory ValidaDiarioBordoRequest.fromJson(Map<String, dynamic> json) =>
      _$ValidaDiarioBordoRequestFromJson(json);
}
