import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/shared/models/enums/tipo_export.dart';

part 'export_request.freezed.dart';
part 'export_request.g.dart';

/// DTO richiesta per l'avvio di un job di export asincrono (solo Admin).
@freezed
class ExportRequest with _$ExportRequest {
  const factory ExportRequest({
    required TipoExport tipo,
    required int edizioneId,
    int? mese,
    int? anno,
  }) = _ExportRequest;

  factory ExportRequest.fromJson(Map<String, dynamic> json) =>
      _$ExportRequestFromJson(json);
}
