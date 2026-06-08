import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/documenti/domain/i_documento_repository.dart';
import 'package:frontend/shared/models/response/documento_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository documenti con supporto upload/download tramite Dio.
class HttpDocumentoRepository extends BaseRepository
    implements IDocumentoRepository {
  final Dio _dio;

  HttpDocumentoRepository(this._dio);

  /// Delega a POST /api/documenti/upload con multipart/form-data e progress callback.
  @override
  Future<DocumentoResponse> upload({
    required PlatformFile file,
    int? lezioneId,
    int? moduloId,
    void Function(int sent, int total)? onProgress,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': file.bytes != null
            ? MultipartFile.fromBytes(file.bytes!, filename: file.name)
            : file.path != null
            ? await MultipartFile.fromFile(file.path!, filename: file.name)
            : throw ArgumentError('PlatformFile non ha né bytes né path'),
      });
      final response = await _dio.post<dynamic>(
        '${ApiConstants.documenti}/upload',
        data: formData,
        queryParameters: {
          if (lezioneId != null) 'lezioneId': lezioneId,
          if (moduloId != null) 'moduloId': moduloId,
        },
        onSendProgress: onProgress,
      );
      return handleResponse(response, DocumentoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/documenti/{id}/download con responseType bytes e progress callback.
  @override
  Future<List<int>> scarica(
    int id, {
    void Function(int received, int total)? onProgress,
  }) async {
    try {
      final response = await _dio.get<List<int>>(
        '${ApiConstants.documenti}/$id/download',
        options: Options(responseType: ResponseType.bytes),
        onReceiveProgress: onProgress,
      );
      return response.data ?? [];
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/documenti/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.documenti}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/documenti/lezione/{lezioneId}.
  @override
  Future<List<DocumentoResponse>> ottieniPerLezione(int lezioneId) async {
    try {
      final response = await _dio.get<dynamic>(
        ApiConstants.documentiPerLezione(lezioneId),
      );
      return handleListResponse(response, DocumentoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/documenti/lezione/{lezioneId}/materiali: accessibile a STUDENTE.
  @override
  Future<List<DocumentoResponse>> ottieniMaterialiLezione(int lezioneId) async {
    try {
      final response = await _dio.get<dynamic>(
        ApiConstants.materialiLezione(lezioneId),
      );
      return handleListResponse(response, DocumentoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
