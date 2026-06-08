import 'package:frontend/shared/models/request/cambio_password_request.dart';
import 'package:frontend/shared/models/request/login_request.dart';
import 'package:frontend/shared/models/request/password_dimenticata_request.dart';
import 'package:frontend/shared/models/request/primo_accesso_request.dart';
import 'package:frontend/shared/models/request/refresh_token_request.dart';
import 'package:frontend/shared/models/response/login_response.dart';

/// Contratto per l'accesso alle API di autenticazione.
abstract class IAuthRepository {
  /// Esegue il login e restituisce i token di accesso e refresh.
  ///
  /// [request] deve contenere username e password validi.
  /// Lancia [NetworkError] se il server non risponde.
  Future<LoginResponse> login(LoginRequest request);

  /// Rinnova il token di accesso tramite il refresh token.
  ///
  /// [request] deve contenere un refresh token non scaduto.
  /// Lancia [NetworkError] se il server non risponde.
  Future<LoginResponse> refresh(RefreshTokenRequest request);

  /// Revoca il refresh token e termina la sessione sul server.
  ///
  /// [request] deve contenere il refresh token attivo.
  Future<void> logout(RefreshTokenRequest request);

  /// Imposta la nuova password al primo accesso (cambio obbligatorio).
  ///
  /// [request] deve contenere la nuova password che soddisfa i requisiti.
  Future<void> primoAccesso(PrimoAccessoRequest request);

  /// Cambia la password dell'utente autenticato.
  ///
  /// [request] deve contenere la password corrente e quella nuova.
  Future<void> cambiaPassword(CambioPasswordRequest request);

  /// Avvia il flusso di recupero password via email.
  ///
  /// [request] deve contenere l'email registrata dell'utente.
  Future<void> passwordDimenticata(PasswordDimenticataRequest request);
}
