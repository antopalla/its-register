import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/export/domain/i_export_repository.dart';
import 'package:frontend/shared/models/request/export_request.dart';
import 'package:frontend/shared/models/response/export_job_response.dart';
import 'package:frontend/shared/models/response/export_job_status_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository export asincroni tramite Dio.
class HttpExportRepository extends BaseRepository implements IExportRepository {
  final Dio _dio;

  HttpExportRepository(this._dio);

  /// Delega a POST /api/exports con body JSON.
  @override
  Future<ExportJobResponse> avvia(ExportRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.exports, data: request.toJson());
      return handleResponse(response, ExportJobResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/exports/{jobId}/status.
  ///
  /// Usato come fallback una-tantum al reconnect WebSocket per sincronizzare
  /// lo stato di un job che potrebbe essere terminato durante la disconnessione.
  @override
  Future<ExportJobStatusResponse> ottieniStato(String jobId) async {
    try {
      final response =
          await _dio.get<dynamic>('${ApiConstants.exports}/$jobId/status');
      return handleResponse(response, ExportJobStatusResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/exports/{jobId}/download con responseType bytes.
  @override
  Future<List<int>> scarica(String jobId) async {
    try {
      final response = await _dio.get<List<int>>(
        '${ApiConstants.exports}/$jobId/download',
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? [];
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
