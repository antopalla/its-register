import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/i_edizione_repository.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/shared/models/request/aggiorna_stato_iscrizione_request.dart';
import 'package:frontend/shared/models/request/docente_modulo_request.dart';
import 'package:frontend/shared/models/request/edizione_request.dart';
import 'package:frontend/shared/models/request/iscrizione_request.dart';
import 'package:frontend/shared/models/response/docente_modulo_response.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista edizioni con CRUD ottimistico.
class EdizioniNotifier extends BaseViewModel<List<EdizioneResponse>> {
  late IEdizioneRepository _repo;

  /// Carica la lista iniziale delle edizioni dal server.
  /// Guarda solo userId (non l'intero authStateProvider) per ricaricare
  /// quando cambia utente, senza re-fetch ad ogni token refresh silenzioso.
  @override
  Future<List<EdizioneResponse>> build() async {
    _repo = ref.watch(edizioneRepositoryProvider);
    ref.watch(authStateProvider.select((s) => s.userId));
    return _repo.ottieni();
  }

  /// Crea una nuova edizione e invalida la lista.
  Future<EdizioneResponse> crea(EdizioneRequest request) async {
    final nuova = await _repo.crea(request);
    ref.invalidateSelf();
    return nuova;
  }

  /// Aggiorna ottimisticamente l'edizione [id] nella lista locale.
  Future<void> aggiorna(int id, EdizioneRequest request) async {
    state = const AsyncLoading<List<EdizioneResponse>>().copyWithPrevious(
      state,
    );
    state = await AsyncValue.guard(() async {
      final aggiornata = await _repo.aggiorna(id, request);
      final lista = await future;
      return lista.map((e) => e.id == id ? aggiornata : e).toList();
    });
  }

  /// Rimuove ottimisticamente l'edizione [id] dalla lista locale.
  Future<void> elimina(int id) async {
    state = const AsyncLoading<List<EdizioneResponse>>().copyWithPrevious(
      state,
    );
    state = await AsyncValue.guard(() async {
      await _repo.elimina(id);
      final lista = await future;
      return lista.where((e) => e.id != id).toList();
    });
  }

  /// Iscrive uno studente all'edizione [edizioneId].
  Future<IscrizioneEdizioneResponse> iscriviStudente(
    int edizioneId,
    IscrizioneRequest request,
  ) => _repo.iscriviStudente(edizioneId, request);

  /// Associa un docente a un modulo dell'edizione [edizioneId].
  Future<DocenteModuloResponse> aggiungiDocenteModulo(
    int edizioneId,
    DocenteModuloRequest request,
  ) => _repo.aggiungiDocenteModulo(edizioneId, request);

  /// Aggiorna lo stato dell'iscrizione [iscrizioneId].
  Future<IscrizioneEdizioneResponse> aggiornaStatoIscrizione(
    int iscrizioneId,
    AggiornaStatoIscrizioneRequest request,
  ) => _repo.aggiornaStatoIscrizione(iscrizioneId, request);
}

/// Provider per la gestione delle edizioni.
final edizioniProvider =
    AsyncNotifierProvider<EdizioniNotifier, List<EdizioneResponse>>(
      EdizioniNotifier.new,
    );

/// Provider per le iscrizioni di un'edizione (family per id edizione).
final iscrizioniEdizioneProvider =
    FutureProvider.family<List<IscrizioneEdizioneResponse>, int>((
      ref,
      edizioneId,
    ) async {
      final repo = ref.watch(edizioneRepositoryProvider);
      return repo.ottieniIscrizioni(edizioneId);
    });

/// Edizioni visibili al docente autenticato.
///
/// Il backend applica lo scoping del ruolo, quindi il provider può riusare il
/// contratto standard delle edizioni senza introdurre uno stack dedicato.
final docenteVisibleEdizioniProvider = FutureProvider<List<EdizioneResponse>>((
  ref,
) async {
  ref.watch(authStateProvider.select((s) => s.userId));
  final repo = ref.watch(edizioneRepositoryProvider);
  return repo.ottieni();
});
