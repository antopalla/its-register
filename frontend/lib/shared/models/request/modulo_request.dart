import 'package:freezed_annotation/freezed_annotation.dart';

part 'modulo_request.freezed.dart';
part 'modulo_request.g.dart';

/// DTO richiesta per la creazione o modifica di un modulo didattico.
/// Il flag riutilizzabile è gestito internamente dal backend (sempre true).
@freezed
class ModuloRequest with _$ModuloRequest {
  const factory ModuloRequest({
    required String nome,
    required int oreTotali,
    String? descrizione,
  }) = _ModuloRequest;

  factory ModuloRequest.fromJson(Map<String, dynamic> json) =>
      _$ModuloRequestFromJson(json);
}
