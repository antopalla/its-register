import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/circolari/domain/i_circolare_repository.dart';
import 'package:frontend/shared/models/request/circolare_request.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository circolari tramite Dio.
class HttpCircolareRepository extends BaseRepository
    implements ICircolareRepository {
  final Dio _dio;

  HttpCircolareRepository(this._dio);

  /// Delega a GET /api/circolari (risposta filtrata per ruolo lato server).
  @override
  Future<List<CircolareResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.circolari);
      return handleListResponse(response, CircolareResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/circolari con body JSON.
  @override
  Future<CircolareResponse> pubblica(CircolareRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.circolari, data: request.toJson());
      return handleResponse(response, CircolareResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
