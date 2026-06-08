import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/admin/domain/i_azienda_repository.dart';
import 'package:frontend/shared/models/request/azienda_request.dart';
import 'package:frontend/shared/models/response/azienda_detail_response.dart';
import 'package:frontend/shared/models/response/azienda_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository aziende tramite Dio.
class HttpAziendaRepository extends BaseRepository
    implements IAziendaRepository {
  final Dio _dio;

  HttpAziendaRepository(this._dio);

  /// Delega a GET /api/admin/aziende.
  @override
  Future<List<AziendaResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.aziende);
      return handleListResponse(response, AziendaResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/aziende/{id}/dettaglio.
  @override
  Future<AziendaDetailResponse> ottieniDettaglio(int id) async {
    try {
      final response =
          await _dio.get<dynamic>(ApiConstants.aziendaDettaglio(id));
      return handleResponse(response, AziendaDetailResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/aziende con body JSON.
  @override
  Future<AziendaResponse> crea(AziendaRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.aziende, data: request.toJson());
      return handleResponse(response, AziendaResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/admin/aziende/{id} con body JSON.
  @override
  Future<AziendaResponse> aggiorna(int id, AziendaRequest request) async {
    try {
      final response = await _dio.put<dynamic>(
        '${ApiConstants.aziende}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, AziendaResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/admin/aziende/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.aziende}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
