import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/network/dio_interceptor.dart';
import 'package:frontend/core/storage/storage_provider.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/features/auth/data/http_auth_repository.dart';
import 'package:frontend/features/auth/domain/auth_service.dart';
import 'package:frontend/features/auth/domain/auth_state.dart';
import 'package:frontend/features/auth/domain/i_auth_repository.dart';
import 'package:frontend/shared/models/request/refresh_token_request.dart';
import 'package:frontend/shared/models/response/login_response.dart';

// Provider importati per l'invalidazione al logout.
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/notifiche/domain/notifiche_provider.dart';
import 'package:frontend/features/chat/domain/conversazioni_provider.dart';
import 'package:frontend/features/chat/domain/chat_repository_providers.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/features/circolari/domain/circolari_provider.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/features/stage/domain/diario_bordo_provider.dart';
import 'package:frontend/features/voti/domain/voti_provider.dart';
import 'package:frontend/features/documenti/domain/documenti_provider.dart';

/// Provider per il repository di autenticazione.
/// Usa un Dio pulito (senza DioInterceptor) per il refresh: evita loop su 401.
final _authDioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
    ),
  );
});

/// Provider per HttpAuthRepository con Dio pulito (no interceptor JWT).
final _authRepositoryProvider = Provider<HttpAuthRepository>((ref) {
  final dio = ref.watch(_authDioProvider);
  return HttpAuthRepository(dio);
});

/// Provider pubblico per IAuthRepository: usato dalle schermate auth
/// che chiamano primoAccesso, cambiaPassword, passwordDimenticata.
final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return ref.watch(_authRepositoryProvider);
});

/// Provider singleton per AuthService.
///
/// Gestisce il ciclo di vita JWT: login, refresh silenzioso, logout.
/// Estende ChangeNotifier: usato come refreshListenable di GoRouter.
///
/// Usa [ChangeNotifierProvider] anziché [Provider] affinché ogni
/// chiamata a notifyListeners() (login/logout) propaghi correttamente
/// le modifiche a tutti i provider dipendenti (es. authStateProvider).
/// Con un semplice Provider[AuthService] Riverpod confronta i riferimenti
/// dell'oggetto restituito: poiché è sempre la stessa istanza singleton,
/// identical(prev, next) == true: nessun rebuild, authStateProvider stale.
final authServiceProvider = ChangeNotifierProvider<AuthService>((ref) {
  final repository = ref.watch(_authRepositoryProvider);
  final storage = ref.watch(storageProvider);
  final ws = ref.watch(webSocketProvider);

  // Il refresh usa il Dio pulito per evitare il loop con DioInterceptor
  final authDio = ref.watch(_authDioProvider);

  final service = AuthService(
    repository: repository,
    storage: storage,
    // Il refreshCallable esegue solo la chiamata HTTP e restituisce i token
    // senza salvarli. Il salvataggio e il guard anti-race-condition
    // avvengono in AuthService.refreshToken(), che controlla _sessionVersion
    // prima di scrivere sullo storage. Questo evita la forward-reference a
    // `service` che Dart non consente nelle closure dell'inizializzatore.
    refreshCallable: (refreshToken) async {
      try {
        final response = await authDio.post<dynamic>(
          ApiConstants.refresh,
          data: RefreshTokenRequest(refreshToken: refreshToken).toJson(),
        );
        final loginResponse = LoginResponse.fromJson(
          response.data as Map<String, dynamic>,
        );
        return (
          accessToken: loginResponse.accessToken,
          refreshToken: loginResponse.refreshToken,
        );
      } catch (_) {
        return null;
      }
    },
    // Connette WebSocket al login manuale (fresh login senza session restore).
    wsConnectCallback: (token) => ws.connect(token),
    // Disconnette WebSocket al logout: libera subscriptions e token obsoleto.
    wsDisconnectCallback: () => ws.disconnect(),
  );

  // Ripristina la sessione all'avvio (token persistiti nello storage).
  // Al login avvenuto connette anche il WebSocket (session restore path).
  service.ripristinaSessione().then((_) {
    if (service.state.isAuthenticated) {
      storage.getAccessToken().then((token) {
        if (token != null) ws.connect(token);
      });
    }
  });

  // ChangeNotifierProvider gestisce automaticamente il dispose del notifier.
  return service;
});

/// Provider per lo stato auth corrente.
/// I widget leggono da qui senza dipendere direttamente da AuthService.
final authStateProvider = Provider<AuthState>((ref) {
  // authServiceProvider è un ChangeNotifier; questo provider si aggiorna
  // quando l'authService chiama notifyListeners()
  final service = ref.watch(authServiceProvider);
  return service.state;
});

/// Provider per DioInterceptor, cablato con le callback di AuthService.
///
/// Il DioInterceptor chiama authService.refreshToken() su 401
/// e authService.logout() se il refresh fallisce.
final dioInterceptorProvider = Provider<DioInterceptor>((ref) {
  final storage = ref.watch(storageProvider);
  final authService = ref.watch(authServiceProvider);

  return DioInterceptor(
    storage: storage,
    onRefreshToken: () => authService.refreshToken(),
    onForceLogout: () => authService.logout(),
  );
});

/// Invalidazione nucleare: quando l'auth transita da autenticato a non-autenticato
/// (logout/force-logout), invalida TUTTI i provider user-scoped.
///
/// Equivale a ciò che succede con un page refresh (tutti i provider ricreati),
/// ma senza ricaricare la pagina. Previene il problema dove lo stato
/// dell'utente precedente (ruolo, lezioni, chat, ecc.) persisteva dopo un
/// logout + login con utente diverso.
///
/// DEVE essere `watch()`-ato da un widget sempre montato (es. ItsRegisterApp)
/// affinché il listener rimanga attivo per l'intero ciclo di vita dell'app.
void _invalidateUserScopedProviders(Ref ref) {
  ref.invalidate(lezioniProvider);
  ref.invalidate(edizioneCalendarioProvider);
  ref.invalidate(lezioniCompletateProvider);
  ref.invalidate(notificheProvider);
  ref.invalidate(notificheNonLetteProvider);
  ref.invalidate(chatMsgsNonLettiProvider);
  ref.invalidate(notificheNotifierProvider);
  ref.invalidate(conversazioniProvider);
  ref.invalidate(selectedChatProvider);
  ref.invalidate(edizioniProvider);
  ref.invalidate(utentiProvider);
  ref.invalidate(circolariProvider);
  ref.invalidate(stageListProvider);
  ref.invalidate(stageProvider);
  ref.invalidate(stageSelezionatoProvider);
  ref.invalidate(diarioBordoProvider);
  ref.invalidate(votiProvider);
  ref.invalidate(documentiProvider);
}

final authSessionResetProvider = Provider<void>((ref) {
  ref.listen<AuthState>(authStateProvider, (prev, next) {
    if (prev == null) return;

    // Logout: da autenticato a non autenticato
    final isLogout = prev.isAuthenticated && !next.isAuthenticated;
    // Switch utente senza passare da logout pulito (edge case) o login diverso
    final isUserSwitch = prev.isAuthenticated &&
        next.isAuthenticated &&
        prev.userId != null &&
        next.userId != null &&
        prev.userId != next.userId;

    if (isLogout || isUserSwitch) {
      _invalidateUserScopedProviders(ref);
    }
  });
});
