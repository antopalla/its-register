import 'package:freezed_annotation/freezed_annotation.dart';

part 'export_job_status_response.freezed.dart';
part 'export_job_status_response.g.dart';

/// DTO risposta per lo stato di un job export.
///
/// Usato sia per la risposta REST di [GET /api/exports/{jobId}/status]
/// (fallback al reconnect WebSocket) sia per deserializzare il payload
/// della notifica push STOMP su `/topic/export/{jobId}`.
@freezed
class ExportJobStatusResponse with _$ExportJobStatusResponse {
  const factory ExportJobStatusResponse({
    required String jobId,
    required String stato,
    String? errore,
    String? dataCompletamento,
  }) = _ExportJobStatusResponse;

  factory ExportJobStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$ExportJobStatusResponseFromJson(json);
}
