import 'package:freezed_annotation/freezed_annotation.dart';

part 'docente_con_totale_ore_response.freezed.dart';
part 'docente_con_totale_ore_response.g.dart';

/// DTO risposta per un docente con il totale ore assegnate nell'edizione.
/// Usato nel tab Docenti della schermata dettaglio edizione.
@freezed
class DocenteConTotaleOreResponse with _$DocenteConTotaleOreResponse {
  const factory DocenteConTotaleOreResponse({
    required int docenteId,
    required String nome,
    required String cognome,
    required String email,
    required int totaleOre,
  }) = _DocenteConTotaleOreResponse;

  factory DocenteConTotaleOreResponse.fromJson(Map<String, dynamic> json) =>
      _$DocenteConTotaleOreResponseFromJson(json);
}
