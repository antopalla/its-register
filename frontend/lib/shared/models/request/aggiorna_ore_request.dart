import 'package:freezed_annotation/freezed_annotation.dart';

part 'aggiorna_ore_request.freezed.dart';
part 'aggiorna_ore_request.g.dart';

/// Request per l'aggiornamento delle ore assegnate a un docente-modulo.
@freezed
class AggiornaOreRequest with _$AggiornaOreRequest {
  const factory AggiornaOreRequest({
    required int oreAssegnate,
  }) = _AggiornaOreRequest;

  factory AggiornaOreRequest.fromJson(Map<String, dynamic> json) =>
      _$AggiornaOreRequestFromJson(json);
}
