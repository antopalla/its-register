import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/calendario/domain/calendario_repository_providers.dart';
import 'package:frontend/features/calendario/domain/i_lezione_repository.dart';
import 'package:frontend/shared/models/request/firma_lezione_request.dart';
import 'package:frontend/shared/models/request/lezione_request.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per l'edizione selezionata nel calendario.
///
/// Usa .select((s) => s.userId) invece di watch(authStateProvider) completo:
/// build() si resetta a null SOLO quando cambia l'utente (login/logout con
/// utente diverso), NON ad ogni token refresh. Senza select, ogni chiamata
/// a authService.notifyListeners() (inclusi i refresh JWT silenziosi)
/// resettava la selezione e svuotava il calendario.
class EdizioneCalendarioNotifier extends Notifier<int?> {
  @override
  int? build() {
    ref.watch(authStateProvider.select((s) => s.userId));
    return null;
  }

  /// Imposta l'edizione selezionata nel calendario.
  ///
  /// Passare `null` per deselezionare e mostrare il calendario vuoto.
  void impostaEdizione(int? edizioneId) {
    state = edizioneId;
  }
}

final edizioneCalendarioProvider =
    NotifierProvider<EdizioneCalendarioNotifier, int?>(
  EdizioneCalendarioNotifier.new,
);

/// Notifier lezioni per un'edizione: aggiornamento ottimistico sulle transizioni stato.
class LezioniNotifier extends BaseViewModel<List<LezioneResponse>> {
  late ILezioneRepository _repo;

  /// Carica le lezioni dal server in base al ruolo e all'edizione selezionata.
  @override
  Future<List<LezioneResponse>> build() async {
    _repo = ref.watch(lezioneRepositoryProvider);
    final authState = ref.watch(authStateProvider);
    final ruolo = authState.ruolo;
    if (ruolo == 'STUDENTE' || ruolo == 'DOCENTE') {
      return _repo.ottieniMie();
    }
    final edizioneId = ref.watch(edizioneCalendarioProvider);
    if (edizioneId != null) {
      return _repo.ottieniPerEdizione(edizioneId);
    }
    return [];
  }

  /// Crea una nuova lezione con aggiornamento ottimistico della lista.
  Future<void> crea(LezioneRequest request) async {
    final prev = state;
    state = const AsyncLoading<List<LezioneResponse>>().copyWithPrevious(state);
    try {
      final nuova = await _repo.crea(request);
      final lista = prev.valueOrNull ?? [];
      state = AsyncData([...lista, nuova]);
    } catch (e) {
      state = prev;
      rethrow;
    }
  }

  /// Aggiorna ottimisticamente la lezione [id] nella lista locale.
  Future<void> aggiorna(int id, LezioneRequest request) async {
    final prev = state;
    state = const AsyncLoading<List<LezioneResponse>>().copyWithPrevious(state);
    try {
      final aggiornata = await _repo.aggiorna(id, request);
      final lista = prev.valueOrNull ?? [];
      state = AsyncData(lista.map((l) => l.id == id ? aggiornata : l).toList());
    } catch (e) {
      state = prev;
      rethrow;
    }
  }

  /// Aggiorna ottimisticamente il campo argomento della lezione [id].
  Future<void> aggiornaArgomento(
    int id,
    String argomento,
    String? esercizi,
  ) async {
    final prev = state;
    state = const AsyncLoading<List<LezioneResponse>>().copyWithPrevious(state);
    try {
      final aggiornata = await _repo.aggiornaArgomento(id, argomento, esercizi);
      final lista = prev.valueOrNull ?? [];
      state = AsyncData(lista.map((l) => l.id == id ? aggiornata : l).toList());
    } catch (e) {
      state = prev;
      rethrow;
    }
  }

  /// Rimuove ottimisticamente la lezione [id] dalla lista locale.
  Future<void> elimina(int id) async {
    final prev = state;
    state = const AsyncLoading<List<LezioneResponse>>().copyWithPrevious(state);
    try {
      await _repo.elimina(id);
      final lista = prev.valueOrNull ?? [];
      state = AsyncData(lista.where((l) => l.id != id).toList());
    } catch (e) {
      state = prev;
      rethrow;
    }
  }

  /// Avvia la lezione: transizione PIANIFICATA a IN_CORSO.
  Future<void> avvia(int id) async {
    final prev = state;
    state = const AsyncLoading<List<LezioneResponse>>().copyWithPrevious(state);
    try {
      final avviata = await _repo.avvia(id);
      final lista = prev.valueOrNull ?? [];
      state = AsyncData(lista.map((l) => l.id == id ? avviata : l).toList());
    } catch (e) {
      state = prev;
      rethrow;
    }
  }

  /// Firma la lezione con le assenze: transizione IN_CORSO a COMPLETATA.
  Future<void> firma(int id, FirmaLezioneRequest request) async {
    final prev = state;
    state = const AsyncLoading<List<LezioneResponse>>().copyWithPrevious(state);
    try {
      final firmata = await _repo.firma(id, request);
      final lista = prev.valueOrNull ?? [];
      state = AsyncData(lista.map((l) => l.id == id ? firmata : l).toList());
    } catch (e) {
      state = prev;
      rethrow;
    }
  }
}

/// Provider per la gestione delle lezioni.
final lezioniProvider =
    AsyncNotifierProvider<LezioniNotifier, List<LezioneResponse>>(
      LezioniNotifier.new,
    );

/// Derived provider: solo le lezioni COMPLETATA per MiePresenzeScreen
final lezioniCompletateProvider = Provider<AsyncValue<List<LezioneResponse>>>((
  ref,
) {
  return ref
      .watch(lezioniProvider)
      .whenData(
        (lezioni) => lezioni.where((l) => l.stato == 'COMPLETATA').toList(),
      );
});

/// Provider derivato: restituisce l'edizioneId per un dato moduloId, cercando nella lista lezioni già caricata.
final edizioneIdPerModuloProvider = Provider.family<int?, int>((ref, moduloId) {
  return ref
      .watch(lezioniProvider)
      .whenOrNull(
        data: (lezioni) => lezioni
            .where((l) => l.moduloId == moduloId)
            .map((l) => l.edizioneId)
            .firstOrNull,
      );
});

/// Provider per gli ID studenti assenti in una lezione: usato dal Registro Presenze.
///
/// Chiama GET /api/lezioni/{id}/assenze e restituisce il Set degli studenteId assenti.
/// Restituisce un Set vuoto se la lezione non ha assenze o in caso di errore.
final assenzaLezioneProvider =
    FutureProvider.family<Set<int>, int>((ref, lezioneId) async {
  final dio = ref.watch(dioProvider);
  try {
    final response = await dio.get<dynamic>(
      ApiConstants.lezioniAssenze(lezioneId),
    );
    final list = (response.data as List<dynamic>?) ?? [];
    return list
        .map((e) => (e as Map<String, dynamic>)['studenteId'])
        .whereType<int>()
        .toSet();
  } catch (_) {
    return {};
  }
});
