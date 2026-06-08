import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/stage/domain/i_stage_repository.dart';
import 'package:frontend/shared/models/request/aggiorna_stage_request.dart';
import 'package:frontend/shared/models/request/presenza_stage_request.dart';
import 'package:frontend/shared/models/request/stage_request.dart';
import 'package:frontend/shared/models/response/presenza_stage_response.dart';
import 'package:frontend/shared/models/response/stage_detail_response.dart';
import 'package:frontend/shared/models/response/stage_response.dart';
import 'package:frontend/shared/models/response/tutor_az_dashboard_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository stage tramite Dio.
class HttpStageRepository extends BaseRepository implements IStageRepository {
  final Dio _dio;

  HttpStageRepository(this._dio);

  /// Delega a POST /api/stage con body JSON.
  @override
  Future<StageResponse> crea(StageRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.stage,
        data: request.toJson(),
      );
      return handleResponse(response, StageResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/stage/{id} con body JSON.
  @override
  Future<StageResponse> aggiorna(int id, AggiornaStageRequest request) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.stage}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, StageResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/stage/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.stage}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/stage/{id}/stato con query param nuovoStato.
  @override
  Future<StageResponse> aggiornaStato(int id, String nuovoStato) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.stage}/$id/stato',
        queryParameters: {'nuovoStato': nuovoStato},
      );
      return handleResponse(response, StageResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/stage/{stageId}/presenze con body JSON.
  @override
  Future<PresenzaStageResponse> registraPresenza(
    int stageId,
    PresenzaStageRequest request,
  ) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.stagePresenze(stageId),
        data: request.toJson(),
      );
      return handleResponse(response, PresenzaStageResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/stage (filtra per utente corrente lato server).
  @override
  Future<List<StageResponse>> ottieniMiei() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.stage);
      return handleListResponse(response, StageResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/stage/tutor-aziendale/dashboard.
  @override
  Future<TutorAzDashboardResponse> ottieniDashboardTutorAziendale() async {
    try {
      final response = await _dio.get<dynamic>(
        ApiConstants.stageTutorAzDashboard,
      );
      return handleResponse(response, TutorAzDashboardResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/stage/{id}/dettaglio.
  @override
  Future<StageDetailResponse> ottieniDettaglio(int id) async {
    try {
      final response =
          await _dio.get<dynamic>(ApiConstants.stageDettaglio(id));
      return handleResponse(response, StageDetailResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/stage/{stageId}/presenze.
  @override
  Future<List<PresenzaStageResponse>> ottieniPresenze(int stageId) async {
    try {
      final response =
          await _dio.get<dynamic>(ApiConstants.stagePresenze(stageId));
      return handleListResponse(response, PresenzaStageResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
