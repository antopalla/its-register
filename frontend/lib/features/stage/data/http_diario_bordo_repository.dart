import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/stage/domain/i_diario_bordo_repository.dart';
import 'package:frontend/shared/models/request/diario_bordo_request.dart';
import 'package:frontend/shared/models/request/valida_diario_bordo_request.dart';
import 'package:frontend/shared/models/response/diario_bordo_response.dart';
import 'package:frontend/shared/models/response/tutor_az_diario_entry_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository diario di bordo tramite Dio.
class HttpDiarioBordoRepository extends BaseRepository
    implements IDiarioBordoRepository {
  final Dio _dio;

  HttpDiarioBordoRepository(this._dio);

  /// Delega a POST /api/diario-bordo con body JSON e query param stageId.
  @override
  Future<DiarioBordoResponse> inserisci(
    int stageId,
    DiarioBordoRequest request,
  ) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.diarioBordo,
        data: request.toJson(),
        queryParameters: {'stageId': stageId},
      );
      return handleResponse(response, DiarioBordoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/diario-bordo/mio con query param stageId.
  @override
  Future<List<DiarioBordoResponse>> ottieniMio(int stageId) async {
    try {
      final response = await _dio.get<dynamic>(
        '${ApiConstants.diarioBordo}/mio',
        queryParameters: {'stageId': stageId},
      );
      return handleListResponse(response, DiarioBordoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/diario-bordo/tutor-aziendale con query param stageId.
  @override
  Future<List<TutorAzDiarioEntryResponse>> ottieniPerTutorAziendale(
    int stageId,
  ) async {
    try {
      final response = await _dio.get<dynamic>(
        ApiConstants.diarioBordoTutorAziendale,
        queryParameters: {'stageId': stageId},
      );
      return handleListResponse(response, TutorAzDiarioEntryResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/diario-bordo/{id}/valida con body JSON.
  @override
  Future<DiarioBordoResponse> valida(
    int id,
    ValidaDiarioBordoRequest request,
  ) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.diarioBordo}/$id/valida',
        data: request.toJson(),
      );
      return handleResponse(response, DiarioBordoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
