import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/calendario/domain/i_lezione_repository.dart';
import 'package:frontend/shared/models/request/firma_lezione_request.dart';
import 'package:frontend/shared/models/request/lezione_request.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository lezioni tramite Dio.
class HttpLezioneRepository extends BaseRepository
    implements ILezioneRepository {
  final Dio _dio;

  HttpLezioneRepository(this._dio);

  /// Delega a GET /api/lezioni con query param edizioneId.
  @override
  Future<List<LezioneResponse>> ottieniPerEdizione(int edizioneId) async {
    try {
      final response = await _dio.get<dynamic>(
        ApiConstants.lezioni,
        queryParameters: {'edizioneId': edizioneId},
      );
      return handleListResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/lezioni/mie (filtra per utente corrente lato server).
  @override
  Future<List<LezioneResponse>> ottieniMie() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.lezioniMie);
      return handleListResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/lezioni con body JSON.
  @override
  Future<LezioneResponse> crea(LezioneRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.lezioni, data: request.toJson());
      return handleResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/lezioni/{id} con body JSON.
  @override
  Future<LezioneResponse> aggiorna(int id, LezioneRequest request) async {
    try {
      final response = await _dio.put<dynamic>(
        '${ApiConstants.lezioni}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/lezioni/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.lezioni}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/lezioni/{id}/avvia (transizione stato PIANIFICATA a IN_CORSO).
  @override
  Future<LezioneResponse> avvia(int id) async {
    try {
      final response =
          await _dio.patch<dynamic>('${ApiConstants.lezioni}/$id/avvia');
      return handleResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/lezioni/{id}/firma con lista assenti (transizione IN_CORSO a COMPLETATA).
  @override
  Future<LezioneResponse> firma(int id, FirmaLezioneRequest request) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.lezioni}/$id/firma',
        data: request.toJson(),
      );
      return handleResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/lezioni/{id}/argomento: solo per DOCENTE proprietario.
  @override
  Future<LezioneResponse> aggiornaArgomento(
      int id, String argomento, String? esercizi) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.lezioni}/$id/argomento',
        data: {
          'argomento': argomento,
          if (esercizi != null) 'esercizi': esercizi,
        },
      );
      return handleResponse(response, LezioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
