import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:frontend/core/storage/secure_storage_service.dart';
import 'package:frontend/features/auth/domain/auth_state.dart';
import 'package:frontend/features/auth/domain/i_auth_repository.dart';
import 'package:frontend/shared/models/request/login_request.dart';
import 'package:frontend/shared/models/request/refresh_token_request.dart';

/// Singleton per il ciclo di vita dell'autenticazione JWT.
///
/// Estende [ChangeNotifier] per essere usato come [refreshListenable] di GoRouter:
/// ogni [notifyListeners] fa rivalutare il redirect guard senza ricostruire l'albero.
///
/// Responsabilità:
/// - Login: salva token, decodifica claims JWT, schedula refresh timer
/// - Refresh silenzioso: chiamato dal DioInterceptor (callback) su 401 e dal timer
/// - Logout: revoca token, cancella storage, resetta stato, notifica GoRouter
class AuthService extends ChangeNotifier {
  final IAuthRepository _repository;
  final SecureStorageService _storage;

  /// Callback per il refresh con Dio separato (senza interceptor).
  ///
  /// Restituisce il nuovo token pair [({accessToken, refreshToken})] in caso
  /// di successo, oppure null in caso di errore. Non salva i token sullo
  /// storage: il salvataggio avviene in [refreshToken] dopo la verifica
  /// della versione di sessione (guard anti-race-condition).
  final Future<({String accessToken, String refreshToken})?>
      Function(String refreshToken) _refreshCallable;

  /// Callback per connettere il WebSocket dopo login/ripristina sessione.
  /// Iniettato dall'authServiceProvider. Senza questa callback, ws.connect()
  /// viene chiamato solo in ripristinaSessione().then(): mai dopo un login
  /// manuale (fresh login senza token in storage).
  final void Function(String accessToken)? _wsConnectCallback;

  /// Callback per disconnettere il WebSocket al logout.
  /// Iniettato dall'authServiceProvider. Libera subscriptions, token e
  /// timer di riconnessione della sessione precedente prima che venga
  /// avviata una nuova sessione per un utente diverso.
  final void Function()? _wsDisconnectCallback;

  AuthState _state = const AuthState.unauthenticated();
  AuthState get state => _state;

  Timer? _refreshTimer;

  /// Versione di sessione: incrementata ad ogni logout.
  ///
  /// Usata in [refreshToken] per rilevare se un'operazione di refresh
  /// asincrona è diventata obsoleta (es. l'utente ha fatto logout mentre
  /// la chiamata HTTP al /refresh era ancora in corso). Se la versione
  /// cambia durante l'attesa, il risultato del refresh viene scartato
  /// senza sovrascrivere i token del nuovo utente.
  int _sessionVersion = 0;

  AuthService({
    required IAuthRepository repository,
    required SecureStorageService storage,
    required Future<({String accessToken, String refreshToken})?>
        Function(String refreshToken) refreshCallable,
    void Function(String accessToken)? wsConnectCallback,
    void Function()? wsDisconnectCallback,
  })  : _repository = repository,
        _storage = storage,
        _refreshCallable = refreshCallable,
        _wsConnectCallback = wsConnectCallback,
        _wsDisconnectCallback = wsDisconnectCallback;

  /// Login: salva token, decodifica claims JWT, schedula refresh timer.
  ///
  /// Incrementa [_sessionVersion] e cancella lo storage PRIMA di salvare i
  /// nuovi token per invalidare eventuali refresh in volo della sessione precedente
  Future<void> login(String username, String password) async {
    // Invalida refresh in volo della sessione precedente (es. timer ADMIN
    // che completa dopo login TUTOR) e pulisce residui storage.
    _sessionVersion++;
    _refreshTimer?.cancel();
    _refreshTimer = null;
    await _storage.deleteTokens();

    final response = await _repository.login(
      LoginRequest(username: username, password: password),
    );

    await _storage.saveAccessToken(response.accessToken);
    await _storage.saveRefreshToken(response.refreshToken);
    await _storage.saveMustChangePassword(response.mustChangePassword);

    final claims = _decodeJwt(response.accessToken);
    _state = _stateFromClaims(
      claims,
      mustChangePassword: response.mustChangePassword,
      usernameFallback: username,
    );

    _scheduleRefresh(response.accessToken);
    // Connette WebSocket dopo login: necessario per i fresh login (nessun
    // token in storage all'avvio; ripristinaSessione non chiama ws.connect).
    _wsConnectCallback?.call(response.accessToken);
    notifyListeners();
  }

  /// Refresh silenzioso del token.
  ///
  /// Chiamato dal [DioInterceptor] su 401 e dal timer 2 minuti prima della scadenza.
  /// Il Dio usato è separato (senza interceptor) per evitare il loop infinito su 401.
  ///
  /// Guard anti-race-condition: cattura [_sessionVersion] prima della chiamata HTTP.
  /// Se la versione cambia durante l'attesa (logout o login di un altro utente),
    /// il token restituito viene scartato senza scrivere sullo storage: evita che
  /// token ADMIN in scadenza sovrascrivano token TUTOR appena salvati.
  Future<bool> refreshToken() async {
    try {
      final storedRefreshToken = await _storage.getRefreshToken();
      if (storedRefreshToken == null) return false;

      // Cattura la versione PRIMA della chiamata HTTP asincrona.
      final versionSnapshot = _sessionVersion;

      final result = await _refreshCallable(storedRefreshToken);
      if (result == null) return false;

      // Se la sessione è cambiata durante l'attesa (logout o re-login di un
      // altro utente), scarta il risultato senza scrivere sullo storage.
      // refresh ADMIN completa dopo login TUTOR, sovrascrivendo i token TUTOR.
      if (_sessionVersion != versionSnapshot) {
        return false;
      }

      await _storage.saveAccessToken(result.accessToken);
      await _storage.saveRefreshToken(result.refreshToken);
      _scheduleRefresh(result.accessToken);
      if (_state.isAuthenticated) {
        final mustChange = await _storage.getMustChangePassword();
        _state = _stateFromClaims(
          _decodeJwt(result.accessToken),
          mustChangePassword: mustChange,
        );
        notifyListeners();
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Logout: revoca token remoto, cancella storage locale, resetta stato.
  ///
  /// Chiamato dall'utente (logout volontario) o dal DioInterceptor (refresh fallito).
  Future<void> logout() async {
    // Evita cascata: richieste in volo senza token (401) non devono rilanciare logout.
    if (!_state.isAuthenticated) return;

    _refreshTimer?.cancel();
    _refreshTimer = null;

    // Incrementa la versione di sessione PRIMA di qualsiasi operazione asincrona.
    // Eventuali operazioni di refresh in volo controlleranno questa versione dopo
    // il completamento HTTP e scarteranno il risultato senza scrivere sullo storage.
    _sessionVersion++;

    // Disconnette il WebSocket prima di eliminare i token: libera subscriptions
    // e impedisce che il timer di riconnessione del vecchio client usi il token
    // obsoleto o interferisca con la sessione del prossimo utente.
    _wsDisconnectCallback?.call();

    try {
      final storedRefresh = await _storage.getRefreshToken();
      if (storedRefresh != null) {
        await _repository.logout(
          RefreshTokenRequest(refreshToken: storedRefresh),
        );
      }
    } catch (_) {
      // Ignora errori di rete: l'utente viene disconnesso localmente comunque
    }

    await _storage.deleteTokens();
    _state = const AuthState.unauthenticated();
    notifyListeners();
  }

  /// Aggiorna lo stato dopo il cambio password obbligatorio (PrimoAccessoScreen).
  void completaPrimoAccesso() {
    _state = _state.copyWith(mustChangePassword: false);
    notifyListeners();
  }

  /// Ripristina la sessione dallo storage locale all'avvio dell'app.
  ///
  /// Dopo un eventuale refresh, ri-legge il token aggiornato dallo storage
  /// per garantire che i claims (ruolo, userId, email) corrispondano al token
  /// effettivamente persistito
  /// dopo refresh che mostravano il ruolo dell'utente precedente).
  Future<void> ripristinaSessione() async {
    var accessToken = await _storage.getAccessToken();
    if (accessToken == null) return;

    final mustChange = await _storage.getMustChangePassword();
    var claims = _decodeJwt(accessToken);

    // Se il token è scaduto, tenta il refresh silenzioso
    final exp = claims['exp'] as int?;
    if (exp != null) {
      final scadenza = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      if (DateTime.now().isAfter(scadenza)) {
        final refreshed = await refreshToken();
        if (!refreshed) return; // Sessione non recuperabile

        // Ri-legge il token aggiornato dal refresh: i claims potrebbero
        // essere diversi (es. ruolo aggiornato lato server).
        accessToken = await _storage.getAccessToken();
        if (accessToken == null) return;
        claims = _decodeJwt(accessToken);
      }
    }

    _state = _stateFromClaims(
      claims,
      mustChangePassword: mustChange,
    );
    notifyListeners();
  }

  /// Costruisce [AuthState] autenticato dai claim JWT decodificati.
  AuthState _stateFromClaims(
    Map<String, dynamic> claims, {
    required bool mustChangePassword,
    String? usernameFallback,
  }) {
    return AuthState(
      isAuthenticated: true,
      mustChangePassword: mustChangePassword,
      ruolo: claims['ruolo'] as String?,
      userId: (claims['uid'] as num?)?.toInt(),
      email: claims['mail'] as String?,
      username: claims['sub'] as String? ?? usernameFallback,
    );
  }

  /// Schedula il refresh del token 2 minuti prima della scadenza.
  void _scheduleRefresh(String accessToken) {
    _refreshTimer?.cancel();

    final claims = _decodeJwt(accessToken);
    final exp = claims['exp'] as int?;
    if (exp == null) return;

    final scadenza = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
    final refreshAt = scadenza.subtract(const Duration(minutes: 2));
    final delay = refreshAt.difference(DateTime.now());

    if (delay.isNegative) {
      refreshToken();
      return;
    }
    _refreshTimer = Timer(delay, () => refreshToken());
  }

  /// Decodifica il payload Base64url del JWT senza verificare la firma.
  ///
  /// Il backend è l'autorità sulla validità: il frontend legge solo i claim
  /// di UI (ruolo, email, scadenza exp) per la navigazione e la visualizzazione.
  Map<String, dynamic> _decodeJwt(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return {};

      String payload = parts[1];
      // Aggiungi padding Base64 standard se mancante
      final paddingNeeded = payload.length % 4;
      if (paddingNeeded == 2) payload += '==';
      if (paddingNeeded == 3) payload += '=';

      final decoded = utf8.decode(base64Url.decode(payload));
      return jsonDecode(decoded) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }
}
