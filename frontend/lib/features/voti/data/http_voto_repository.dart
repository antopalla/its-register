import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/voti/domain/i_voto_repository.dart';
import 'package:frontend/shared/models/request/voto_request.dart';
import 'package:frontend/shared/models/response/voto_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository voti tramite Dio.
class HttpVotoRepository extends BaseRepository implements IVotoRepository {
  final Dio _dio;

  HttpVotoRepository(this._dio);

  /// Delega a POST /api/voti con body JSON.
  @override
  Future<VotoResponse> inserisci(VotoRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.voti, data: request.toJson());
      return handleResponse(response, VotoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/voti/studente/{studenteId}.
  @override
  Future<List<VotoResponse>> ottieniPerStudente(int studenteId) async {
    try {
      final response = await _dio.get<dynamic>(
        '${ApiConstants.voti}/studente/$studenteId',
      );
      return handleListResponse(response, VotoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
