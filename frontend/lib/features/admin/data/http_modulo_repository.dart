import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/admin/domain/i_modulo_repository.dart';
import 'package:frontend/shared/models/request/modulo_request.dart';
import 'package:frontend/shared/models/response/gate_valutazione_response.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/models/response/valutazione_aula_preview_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository moduli tramite Dio.
class HttpModuloRepository extends BaseRepository implements IModuloRepository {
  final Dio _dio;

  HttpModuloRepository(this._dio);

  /// Delega a GET /api/admin/moduli.
  @override
  Future<List<ModuloResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.moduli);
      return handleListResponse(response, ModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/moduli con body JSON.
  @override
  Future<ModuloResponse> crea(ModuloRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.moduli, data: request.toJson());
      return handleResponse(response, ModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/admin/moduli/{id} con body JSON.
  @override
  Future<ModuloResponse> aggiorna(int id, ModuloRequest request) async {
    try {
      final response = await _dio.put<dynamic>(
        '${ApiConstants.moduli}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, ModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/admin/moduli/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.moduli}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/moduli/{id}/doc-chiusura con query param tipo e edizioneId.
  /// Riceve la risposta come byte array (responseType bytes).
  @override
  Future<List<int>> generaDocumentoChiusura(
      int id, String tipo, int edizioneId) async {
    try {
      final response = await _dio.post<List<int>>(
        '${ApiConstants.moduli}/$id/doc-chiusura',
        queryParameters: {'tipo': tipo, 'edizioneId': edizioneId},
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? [];
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/moduli/{moduloId}/valutazione-gate?edizioneId={edizioneId}.
  @override
  Future<GateValutazioneResponse> ottieniGateValutazione(
      int moduloId, int edizioneId) async {
    try {
      final response = await _dio
          .get<dynamic>(ApiConstants.moduloGate(moduloId, edizioneId));
      return handleResponse(response, GateValutazioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/moduli/{moduloId}/valutazione-aula-preview?edizioneId={edizioneId}.
  @override
  Future<ValutazioneAulaPreviewResponse> ottieniAnteprimaAula(
      int moduloId, int edizioneId) async {
    try {
      final response = await _dio.get<dynamic>(
          ApiConstants.moduloAulaPreview(moduloId, edizioneId));
      return handleResponse(response, ValutazioneAulaPreviewResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/moduli/{moduloId}/scheda-studente-pdf?edizioneId={edizioneId}&studenteId={studenteId}.
  /// Riceve il PDF come byte array.
  @override
  Future<List<int>> generaSchedaStudentePdf(
      int moduloId, int edizioneId, int studenteId) async {
    try {
      final response = await _dio.get<List<int>>(
        ApiConstants.moduloSchedaStudentePdf(moduloId, edizioneId, studenteId),
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data ?? [];
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
