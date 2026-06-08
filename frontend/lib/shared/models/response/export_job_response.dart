import 'package:freezed_annotation/freezed_annotation.dart';

part 'export_job_response.freezed.dart';
part 'export_job_response.g.dart';

/// DTO risposta all'avvio di un job export asincrono.
///
/// Il jobId viene usato per iscriversi al topic STOMP
/// `/topic/export/{jobId}` e ricevere la notifica push di completamento.
@freezed
class ExportJobResponse with _$ExportJobResponse {
  const factory ExportJobResponse({
    required String jobId,
    required String stato,
  }) = _ExportJobResponse;

  factory ExportJobResponse.fromJson(Map<String, dynamic> json) =>
      _$ExportJobResponseFromJson(json);
}
