import 'package:freezed_annotation/freezed_annotation.dart';

part 'primo_accesso_request.freezed.dart';
part 'primo_accesso_request.g.dart';

/// DTO richiesta per il cambio password obbligatorio al primo accesso.
/// Usato dalla route bloccante /primo-accesso.
@freezed
class PrimoAccessoRequest with _$PrimoAccessoRequest {
  const factory PrimoAccessoRequest({
    required String nuovaPassword,
    required String confermaPassword,
  }) = _PrimoAccessoRequest;

  factory PrimoAccessoRequest.fromJson(Map<String, dynamic> json) =>
      _$PrimoAccessoRequestFromJson(json);
}
