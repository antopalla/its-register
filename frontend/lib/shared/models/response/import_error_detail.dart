import 'package:freezed_annotation/freezed_annotation.dart';

part 'import_error_detail.freezed.dart';
part 'import_error_detail.g.dart';

/// DTO per un singolo errore in un import massivo CSV/XLSX.
/// Mostrato nella ImportErrorTable (HTTP 422).
@freezed
class ImportErrorDetail with _$ImportErrorDetail {
  const factory ImportErrorDetail({
    required int riga,
    required String campo,
    required String messaggio,
  }) = _ImportErrorDetail;

  factory ImportErrorDetail.fromJson(Map<String, dynamic> json) =>
      _$ImportErrorDetailFromJson(json);
}
