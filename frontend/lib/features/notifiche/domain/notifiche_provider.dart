import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/notifiche/domain/notifiche_repository_providers.dart';
import 'package:frontend/shared/models/response/notifica_response.dart';

/// StreamProvider per le notifiche: push via WebSocket + fallback REST.
///
/// Dipende da [authStateProvider.userId]: si ricostruisce quando l'utente
/// cambia (login/logout/switch utente). Questo garantisce che la subscription
/// WebSocket e la lista notifiche ripartano da zero per il nuovo utente,
/// evitando che notifiche di un utente precedente (es. ADMIN) compaiano
/// nella sessione del nuovo utente (es. TUTOR).
final notificheProvider = StreamProvider<List<NotificaResponse>>((ref) async* {
  // Rebuild su cambio utente: ricrea subscription WS per il nuovo utente.
  ref.watch(authStateProvider.select((s) => s.userId));

  final repo = ref.watch(notificaRepositoryProvider);
  final ws = ref.watch(webSocketProvider);

  // Caricamento iniziale via REST (fallback offline e avvio sessione)
  final iniziali = await repo.ottieni();
  yield iniziali;

  final controller = StreamController<List<NotificaResponse>>();
  var lista = List<NotificaResponse>.from(iniziali);

  // Sottoscrizione push WebSocket per notifiche in arrivo
  ws.subscribe(ApiConstants.wsQueueNotifiche, (frame) {
    if (frame.body != null) {
      try {
        final nuova = NotificaResponse.fromJson(
          jsonDecode(frame.body!) as Map<String, dynamic>,
        );
        lista = [nuova, ...lista];
        controller.add(lista);
      } catch (_) {}
    }
  });

  ref.onDispose(() {
    ws.unsubscribe(ApiConstants.wsQueueNotifiche);
    controller.close();
  });

  yield* controller.stream;
});

/// Badge counter: notifiche non lette. Derivato da [notificheNotifierProvider]
/// per riflettere immediatamente le letture locali (non solo i push WS).
final notificheNonLetteProvider = Provider<int>((ref) {
  return ref.watch(notificheNotifierProvider).valueOrNull
          ?.where((n) => !n.letto)
          .length ??
      0;
});

/// Badge counter: messaggi chat non letti (tipo == 'Nuovo messaggio').
///
/// Il backend serializza TipoNotifica.NUOVO_MESSAGGIO come label italiana
/// tramite NotificaMapper.tipoToLabel come "Nuovo messaggio".
/// Derivato da [notificheNotifierProvider] per riflettere immediatamente le
/// letture locali. Usato per mostrare il badge sul pulsante Chat nella sidebar.
final chatMsgsNonLettiProvider = Provider<int>((ref) {
  return ref.watch(notificheNotifierProvider).valueOrNull
          ?.where((n) => !n.letto && n.tipo == 'Nuovo messaggio')
          .length ??
      0;
});

/// Notifier per segnare notifiche come lette.
///
/// Mantiene [_localReadIds] per preservare lo stato di lettura locale anche
/// quando [notificheProvider] emette un nuovo valore (push WebSocket), evitando
/// che i badge vengano ripristinati a "non letti" all'arrivo di una nuova notifica.
///
/// [_lastUserId] traccia l'utente corrente: quando cambia, [_localReadIds] viene
/// svuotato per evitare che gli ID di lettura di un utente (es. ADMIN) vengano
/// ereditati dalla sessione del nuovo utente (es. TUTOR).
class NotificheNotifier extends AsyncNotifier<List<NotificaResponse>> {
  /// ID delle notifiche segnate come lette in questa sessione.
  final Set<int> _localReadIds = {};

  /// Ultimo userId noto: usato per rilevare il cambio di utente.
  int? _lastUserId;

  /// Costruisce la lista sincronizzata con [notificheProvider], applicando
  /// le letture locali persistenti anche dopo un rebuild da push WebSocket.
  @override
  Future<List<NotificaResponse>> build() async {
    // Svuota _localReadIds quando l'utente cambia (login/logout/switch).
    // Usa select per limitare i rebuild solo ai cambi di userId, non ad ogni
    // notifyListeners() dell'AuthService (es. refresh JWT silenzioso).
    final currentUserId =
        ref.watch(authStateProvider.select((s) => s.userId));
    if (currentUserId != _lastUserId) {
      _lastUserId = currentUserId;
      _localReadIds.clear();
    }

    final freshList = ref.watch(notificheProvider).valueOrNull;
    if (freshList == null) return [];
    if (_localReadIds.isEmpty) return freshList;
    return [
      for (final n in freshList)
        _localReadIds.contains(n.id) ? n.copyWith(letto: true) : n,
    ];
  }

  /// Segna la notifica [id] come letta con aggiornamento ottimistico.
  Future<void> segnaLetta(int id) async {
    final repo = ref.read(notificaRepositoryProvider);
    final lista = state.valueOrNull ?? [];

    _localReadIds.add(id);
    // Aggiornamento ottimistico
    state = AsyncData(
      lista.map((n) => n.id == id ? n.copyWith(letto: true) : n).toList(),
    );
    try {
      await repo.segnaComeLetta(id);
    } catch (_) {
      _localReadIds.remove(id); // rollback lettura locale
      state = AsyncData(lista);
    }
  }
}

/// Provider notifier per la lettura delle notifiche.
final notificheNotifierProvider =
    AsyncNotifierProvider<NotificheNotifier, List<NotificaResponse>>(
  NotificheNotifier.new,
);
