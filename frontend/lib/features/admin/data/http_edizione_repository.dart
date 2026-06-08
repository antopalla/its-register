import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/admin/domain/i_edizione_repository.dart';
import 'package:frontend/shared/models/request/aggiorna_ore_request.dart';
import 'package:frontend/shared/models/request/aggiorna_stato_iscrizione_request.dart';
import 'package:frontend/shared/models/request/docente_modulo_request.dart';
import 'package:frontend/shared/models/request/edizione_request.dart';
import 'package:frontend/shared/models/request/iscrizione_request.dart';
import 'package:frontend/shared/models/response/docente_con_totale_ore_response.dart';
import 'package:frontend/shared/models/response/docente_modulo_response.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository edizioni tramite Dio.
class HttpEdizioneRepository extends BaseRepository
    implements IEdizioneRepository {
  final Dio _dio;

  HttpEdizioneRepository(this._dio);

  /// Delega a GET /api/admin/edizioni.
  @override
  Future<List<EdizioneResponse>> ottieni() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.edizioni);
      return handleListResponse(response, EdizioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/edizioni con body JSON.
  @override
  Future<EdizioneResponse> crea(EdizioneRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
          ApiConstants.edizioni, data: request.toJson());
      return handleResponse(response, EdizioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/admin/edizioni/{id} con body JSON.
  @override
  Future<EdizioneResponse> aggiorna(int id, EdizioneRequest request) async {
    try {
      final response = await _dio.put<dynamic>(
        '${ApiConstants.edizioni}/$id',
        data: request.toJson(),
      );
      return handleResponse(response, EdizioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a DELETE /api/admin/edizioni/{id}.
  @override
  Future<void> elimina(int id) async {
    try {
      await _dio.delete<dynamic>('${ApiConstants.edizioni}/$id');
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/edizioni/{edizioneId}/iscrizioni con body JSON.
  @override
  Future<IscrizioneEdizioneResponse> iscriviStudente(
    int edizioneId,
    IscrizioneRequest request,
  ) async {
    try {
      final response = await _dio.post<dynamic>(
        '${ApiConstants.edizioni}/$edizioneId/iscrizioni',
        data: request.toJson(),
      );
      return handleResponse(response, IscrizioneEdizioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/admin/edizioni/{edizioneId}/docente-modulo con body JSON.
  @override
  Future<DocenteModuloResponse> aggiungiDocenteModulo(
    int edizioneId,
    DocenteModuloRequest request,
  ) async {
    try {
      final response = await _dio.post<dynamic>(
        '${ApiConstants.edizioni}/$edizioneId/docente-modulo',
        data: request.toJson(),
      );
      return handleResponse(response, DocenteModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PATCH /api/admin/iscrizioni/{iscrizioneId}/stato con body JSON.
  @override
  Future<IscrizioneEdizioneResponse> aggiornaStatoIscrizione(
    int iscrizioneId,
    AggiornaStatoIscrizioneRequest request,
  ) async {
    try {
      final response = await _dio.patch<dynamic>(
        '${ApiConstants.iscrizioni}/$iscrizioneId/stato',
        data: request.toJson(),
      );
      return handleResponse(response, IscrizioneEdizioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/admin/edizioni/{edizioneId}/moduli.
  @override
  Future<List<ModuloResponse>> ottieniModuli(int edizioneId) async {
    try {
      final response =
          await _dio.get<dynamic>(ApiConstants.edizioneModuli(edizioneId));
      return handleListResponse(response, ModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/admin/edizioni/{edizioneId}/iscrizioni.
  @override
  Future<List<IscrizioneEdizioneResponse>> ottieniIscrizioni(
      int edizioneId) async {
    try {
      final response = await _dio
          .get<dynamic>(ApiConstants.edizioneIscrizioni(edizioneId));
      return handleListResponse(response, IscrizioneEdizioneResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/edizioni/{edizioneId}/assignments.
  @override
  Future<List<DocenteModuloResponse>> ottieniAssignments(int edizioneId) async {
    try {
      final response = await _dio
          .get<dynamic>(ApiConstants.edizioneAssignments(edizioneId));
      return handleListResponse(response, DocenteModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a PUT /api/edizioni/{edizioneId}/assignments/{assignmentId}.
  @override
  Future<DocenteModuloResponse> aggiornaOreAssegnate(
    int edizioneId,
    int assignmentId,
    AggiornaOreRequest request,
  ) async {
    try {
      final response = await _dio.put<dynamic>(
        ApiConstants.edizioneAssignment(edizioneId, assignmentId),
        data: request.toJson(),
      );
      return handleResponse(response, DocenteModuloResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/edizioni/{edizioneId}/studenti.
  @override
  Future<List<UtenteResponse>> ottieniStudentiEdizione(int edizioneId) async {
    try {
      final response =
          await _dio.get<dynamic>(ApiConstants.edizioneStudenti(edizioneId));
      return handleListResponse(response, UtenteResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a GET /api/edizioni/{edizioneId}/docenti.
  @override
  Future<List<DocenteConTotaleOreResponse>> ottieniDocentiConOre(
      int edizioneId) async {
    try {
      final response =
          await _dio.get<dynamic>(ApiConstants.edizioneDocenti(edizioneId));
      return handleListResponse(response, DocenteConTotaleOreResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
