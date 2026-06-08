import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/response/import_error_detail.dart';
import 'package:frontend/shared/models/response/import_warning_detail.dart';

part 'import_result_response.freezed.dart';
part 'import_result_response.g.dart';

/// DTO risposta per il risultato di un import massivo utenti.
///
/// [zipUrlPersonale] non null dopo import Elenco Personale riuscito.
/// [zipUrlStudenti] non null dopo import Elenco Partecipanti riuscito.
/// Entrambi null quando [importati] == 0.
@freezed
class ImportResultResponse with _$ImportResultResponse {
  const factory ImportResultResponse({
    required int totaleRighe,
    required int importati,
    required List<ImportErrorDetail> errori,
    @Default([]) List<ImportWarningDetail> avvertimenti,
    String? zipUrlPersonale,
    String? zipUrlStudenti,
  }) = _ImportResultResponse;

  factory ImportResultResponse.fromJson(Map<String, dynamic> json) =>
      _$ImportResultResponseFromJson(json);
}
