import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/chat/domain/i_conversazione_repository.dart';
import 'package:frontend/shared/models/request/conversazione_request.dart';
import 'package:frontend/shared/models/request/partecipante_request.dart';
import 'package:frontend/shared/models/response/conversazione_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository conversazioni tramite Dio.
class HttpConversazioneRepository extends BaseRepository
    implements IConversazioneRepository {
  final Dio _dio;

  HttpConversazioneRepository(this._dio);

  /// Delega a GET /api/conversazioni.
  @override
  Future<List<ConversazioneResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.conversazioni);
      return handleListResponse(response, ConversazioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/conversazioni con body JSON.
  @override
  Future<ConversazioneResponse> crea(ConversazioneRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.conversazioni,
        data: request.toJson(),
      );
      return handleResponse(response, ConversazioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/conversazioni/{id}/partecipanti con body JSON.
  @override
  Future<ConversazioneResponse> aggiungiPartecipante(
    int id,
    PartecipanteRequest request,
  ) async {
    try {
      final response = await _dio.post<dynamic>(
        '${ApiConstants.conversazioni}/$id/partecipanti',
        data: request.toJson(),
      );
      return handleResponse(response, ConversazioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/conversazioni/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<void>('${ApiConstants.conversazioni}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
