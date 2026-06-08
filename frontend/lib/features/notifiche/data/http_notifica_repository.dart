import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/notifiche/domain/i_notifica_repository.dart';
import 'package:frontend/shared/models/response/notifica_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository notifiche tramite Dio.
class HttpNotificaRepository extends BaseRepository
    implements INotificaRepository {
  final Dio _dio;

  HttpNotificaRepository(this._dio);

  /// Delega a GET /api/notifiche. Gestisce risposta paginata Spring (chiave 'content').
  @override
  Future<List<NotificaResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.notifiche);
      final data = response.data;
      if (data is Map<String, dynamic> && data.containsKey('content')) {
        return (data['content'] as List)
            .cast<Map<String, dynamic>>()
            .map(NotificaResponse.fromJson)
            .toList();
      }
      return handleListResponse(response, NotificaResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/notifiche/{id}/letta.
  @override
  Future<NotificaResponse> segnaComeLetta(int id) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.notifiche}/$id/letta',
      );
      return handleResponse(response, NotificaResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
