import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/admin/domain/i_finanziamento_repository.dart';
import 'package:frontend/shared/models/request/finanziamento_request.dart';
import 'package:frontend/shared/models/response/finanziamento_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository finanziamenti tramite Dio.
class HttpFinanziamentoRepository extends BaseRepository
    implements IFinanziamentoRepository {
  final Dio _dio;

  HttpFinanziamentoRepository(this._dio);

  /// Delega a GET /api/admin/finanziamenti.
  @override
  Future<List<FinanziamentoResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.finanziamenti);
      return handleListResponse(response, FinanziamentoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/finanziamenti con body JSON.
  @override
  Future<FinanziamentoResponse> crea(FinanziamentoRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.finanziamenti,
        data: request.toJson(),
      );
      return handleResponse(response, FinanziamentoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/admin/finanziamenti/{id} con body JSON.
  @override
  Future<FinanziamentoResponse> aggiorna(
    int id,
    FinanziamentoRequest request,
  ) async {
    try {
      final response = await _dio.put<dynamic>(
        '${ApiConstants.finanziamenti}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, FinanziamentoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/admin/finanziamenti/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.finanziamenti}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
