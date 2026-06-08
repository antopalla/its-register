import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/admin/domain/i_utente_repository.dart';
import 'package:frontend/shared/models/request/utente_request.dart';
import 'package:frontend/shared/models/response/credenzial_download_response.dart';
import 'package:frontend/shared/models/response/import_result_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository utenti tramite Dio.
class HttpUtenteRepository extends BaseRepository implements IUtenteRepository {
  final Dio _dio;

  HttpUtenteRepository(this._dio);

  /// Delega a GET /api/users/all. Restituisce tutti gli utenti inclusi i disattivati.
  /// Richiede ROLE_ADMIN.
  @override
  Future<List<UtenteResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>('/api/users/all');
      final data = response.data;
      if (data is Map<String, dynamic> && data.containsKey('content')) {
        return (data['content'] as List)
            .cast<Map<String, dynamic>>()
            .map(UtenteResponse.fromJson)
            .toList();
      }
      return handleListResponse(response, UtenteResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/users. Restituisce solo gli utenti attivi.
  /// Accessibile a ROLE_ADMIN e ROLE_TUTOR.
  @override
  Future<List<UtenteResponse>> otteniAttivi() async {
    try {
      final response = await _dio.get<dynamic>('/api/users');
      return handleListResponse(response, UtenteResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/utenti con body JSON.
  @override
  Future<CredenzialDownloadResponse> crea(UtenteRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.utenti,
        data: request.toJson(),
      );
      return handleResponse(response, CredenzialDownloadResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/admin/utenti/{id} con body JSON.
  @override
  Future<UtenteResponse> aggiorna(int id, UtenteRequest request) async {
    try {
      final response = await _dio.put<dynamic>(
        '${ApiConstants.utenti}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, UtenteResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/admin/utenti/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.utenti}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/utenti/import con multipart/form-data.
  ///
  /// [edizioneId] è incluso nei queryParameters solo se non null
  /// (obbligatorio per Partecipanti, omesso per Personale).
  @override
  Future<ImportResultResponse> importa(
    PlatformFile file,
    int? edizioneId,
  ) async {
    try {
      final formData = FormData.fromMap({
        'file': file.bytes != null
            ? MultipartFile.fromBytes(
                file.bytes!,
                filename: file.name,
              )
            : await MultipartFile.fromFile(file.path!, filename: file.name),
      });
      final response = await _dio.post<dynamic>(
        ApiConstants.importUtenti,
        data: formData,
        queryParameters: {
          if (edizioneId != null) 'edizioneId': edizioneId,
        },
      );
      return handleResponse(response, ImportResultResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET {zipUrl} con responseType bytes per il download del ZIP credenziali.
  @override
  Future<List<int>> scaricaZipImport(String zipUrl) async {
    try {
      final response = await _dio.get<List<int>>(
        zipUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? [];
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/admin/utenti/{id}/credenziali con responseType bytes.
  @override
  Future<List<int>> scaricaCredenziali(int id) async {
    try {
      final response = await _dio.get<List<int>>(
        '${ApiConstants.utenti}/$id/credenziali',
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? [];
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/reset-password/{id}.
  @override
  Future<CredenzialDownloadResponse> resetPassword(int id) async {
    try {
      final response = await _dio.post<dynamic>(
        '${ApiConstants.resetPassword}/$id',
      );
      return handleResponse(response, CredenzialDownloadResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
