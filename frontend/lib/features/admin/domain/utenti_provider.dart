import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/aziende_provider.dart';
import 'package:frontend/features/admin/domain/i_utente_repository.dart';
import 'package:frontend/shared/models/request/utente_request.dart';
import 'package:frontend/shared/models/response/credenzial_download_response.dart';
import 'package:frontend/shared/models/response/import_result_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per la lista utenti con CRUD ottimistico.
class UtentiNotifier extends BaseViewModel<List<UtenteResponse>> {
  late IUtenteRepository _repo;

  /// Carica la lista iniziale degli utenti dal server.
  @override
  Future<List<UtenteResponse>> build() async {
    _repo = ref.watch(utenteRepositoryProvider);
    return _repo.ottieni();
  }

  /// Crea un utente e restituisce le credenziali per il download .txt.
  ///
  /// Se l'utente è un TUTOR_AZ, invalida anche il dettaglio dell'azienda
  /// associata in modo che la lista tutor sia aggiornata senza refresh.
  Future<CredenzialDownloadResponse> crea(UtenteRequest request) async {
    final credenziali = await _repo.crea(request);
    ref.invalidateSelf();
    if (request.aziendaId != null) {
      ref.invalidate(aziendaDetailProvider(request.aziendaId!));
    }
    return credenziali;
  }

  /// Aggiorna ottimisticamente l'utente [id] nella lista locale.
  ///
  /// Se l'utente era o diventa TUTOR_AZ, invalida il dettaglio delle aziende
  /// coinvolte (vecchia e nuova) per mantenere la cache coerente.
  Future<void> aggiorna(int id, UtenteRequest request) async {
    // Salva il vecchio aziendaId prima dell'aggiornamento per gestire i cambi azienda.
    final oldAziendaId = state.valueOrNull
        ?.where((u) => u.id == id)
        .firstOrNull
        ?.aziendaId;
    final previousList = state.valueOrNull ?? [];
    state = const AsyncLoading<List<UtenteResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final aggiornato = await _repo.aggiorna(id, request);
      return previousList.map((u) => u.id == id ? aggiornato : u).toList();
    });
    // Invalida aziendaDetailProvider per la vecchia e la nuova azienda.
    if (request.aziendaId != null) {
      ref.invalidate(aziendaDetailProvider(request.aziendaId!));
    }
    if (oldAziendaId != null && oldAziendaId != request.aziendaId) {
      ref.invalidate(aziendaDetailProvider(oldAziendaId));
    }
  }

  /// Rimuove ottimisticamente l'utente [id] dalla lista locale.
  Future<void> elimina(int id) async {
    state = const AsyncLoading<List<UtenteResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      await _repo.elimina(id);
      final lista = await future;
      return lista.where((u) => u.id != id).toList();
    });
  }

  /// Importa utenti da file e invalida la lista.
  ///
  /// [edizioneId] obbligatorio per Elenco Partecipanti, opzionale per Elenco Personale.
  Future<ImportResultResponse> importa(
    PlatformFile file,
    int? edizioneId,
  ) async {
    final result = await _repo.importa(file, edizioneId);
    ref.invalidateSelf();
    return result;
  }

  /// Scarica il ZIP credenziali per un job di import e restituisce i byte.
  ///
  /// [zipUrl] è il path relativo restituito dal backend nella risposta dell'import.
  Future<List<int>> scaricaZipImport(String zipUrl) =>
      _repo.scaricaZipImport(zipUrl);

  /// Genera nuove credenziali per [id] senza toccare la lista locale.
  Future<CredenzialDownloadResponse> resetPassword(int id) =>
      _repo.resetPassword(id);
}

/// Provider per la gestione degli utenti admin.
final utentiProvider =
    AsyncNotifierProvider<UtentiNotifier, List<UtenteResponse>>(
  UtentiNotifier.new,
);

/// Provider sola-lettura per la lista degli utenti attivi.
/// Usa GET /api/users: accessibile a ROLE_ADMIN e ROLE_TUTOR.
/// Impiegato nelle schermate tutor (StudentiScreen, RegistroPresenzeScreen)
/// al posto di [utentiProvider] che chiama /api/users/all (solo ADMIN).
final utentiAttiviProvider =
    FutureProvider<List<UtenteResponse>>((ref) async {
  final repo = ref.watch(utenteRepositoryProvider);
  return repo.otteniAttivi();
});

/// Provider family per URL download credenziali di un utente specifico.
final credenzialiProvider =
    FutureProvider.family<CredenzialDownloadResponse, int>((ref, userId) async {
  final repo = ref.watch(utenteRepositoryProvider);
  return repo.resetPassword(userId);
});
