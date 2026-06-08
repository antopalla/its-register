import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/auth/domain/i_auth_repository.dart';
import 'package:frontend/shared/models/request/cambio_password_request.dart';
import 'package:frontend/shared/models/request/login_request.dart';
import 'package:frontend/shared/models/request/password_dimenticata_request.dart';
import 'package:frontend/shared/models/request/primo_accesso_request.dart';
import 'package:frontend/shared/models/request/refresh_token_request.dart';
import 'package:frontend/shared/models/response/login_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione HTTP del repository di autenticazione tramite Dio.
class HttpAuthRepository extends BaseRepository implements IAuthRepository {
  final Dio _dio;

  HttpAuthRepository(this._dio);

  /// Delega a POST /api/auth/login con credenziali JSON.
  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.login,
        data: request.toJson(),
      );
      return handleResponse(response, LoginResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/auth/refresh con il refresh token.
  @override
  Future<LoginResponse> refresh(RefreshTokenRequest request) async {
    try {
      final response = await _dio.post<dynamic>(
        ApiConstants.refresh,
        data: request.toJson(),
      );
      return handleResponse(response, LoginResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/auth/logout per revocare il refresh token.
  @override
  Future<void> logout(RefreshTokenRequest request) async {
    try {
      await _dio.post<dynamic>(ApiConstants.logout, data: request.toJson());
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/auth/primo-accesso con la nuova password.
  @override
  Future<void> primoAccesso(PrimoAccessoRequest request) async {
    try {
      await _dio.post<dynamic>(
          ApiConstants.primoAccesso, data: request.toJson());
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/auth/cambia-password con vecchia e nuova password.
  @override
  Future<void> cambiaPassword(CambioPasswordRequest request) async {
    try {
      await _dio.post<dynamic>(
          ApiConstants.cambiaPassword, data: request.toJson());
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  /// Delega a POST /api/auth/password-dimenticata con l'email dell'utente.
  @override
  Future<void> passwordDimenticata(PasswordDimenticataRequest request) async {
    try {
      await _dio.post<dynamic>(
        ApiConstants.passwordDimenticata,
        data: request.toJson(),
      );
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
