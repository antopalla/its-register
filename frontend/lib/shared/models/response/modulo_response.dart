import 'package:freezed_annotation/freezed_annotation.dart';

part 'modulo_response.freezed.dart';
part 'modulo_response.g.dart';

/// DTO risposta per un modulo didattico.
@freezed
class ModuloResponse with _$ModuloResponse {
  const factory ModuloResponse({
    required int id,
    required String nome,
    required int oreTotali,
    String? descrizione,
    required bool riutilizzabile,
  }) = _ModuloResponse;

  factory ModuloResponse.fromJson(Map<String, dynamic> json) =>
      _$ModuloResponseFromJson(json);
}
