import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/i_edizione_repository.dart';
import 'package:frontend/shared/models/enums/stato_iscrizione.dart';
import 'package:frontend/shared/models/request/aggiorna_ore_request.dart';
import 'package:frontend/shared/models/request/aggiorna_stato_iscrizione_request.dart';
import 'package:frontend/shared/models/request/iscrizione_request.dart';
import 'package:frontend/shared/models/response/docente_con_totale_ore_response.dart';
import 'package:frontend/shared/models/response/docente_modulo_response.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';

// ============================================================
// Assignments Notifier (tab Panoramica)
// ============================================================

/// Notifier per le assegnazioni docente-modulo di una specifica edizione.
/// Supporta aggiornamento ore_assegnate con reload dopo salvataggio.
class EdizioneAssignmentsNotifier
    extends FamilyAsyncNotifier<List<DocenteModuloResponse>, int> {
  late IEdizioneRepository _repo;

  /// Carica le assegnazioni docente-modulo dell'edizione [edizioneId].
  @override
  Future<List<DocenteModuloResponse>> build(int edizioneId) async {
    _repo = ref.watch(edizioneRepositoryProvider);
    return _repo.ottieniAssignments(edizioneId);
  }

  /// Aggiorna le ore assegnate per l'assegnazione [assignmentId].
  /// Dopo il salvataggio ricarica la lista per garantire consistenza col backend.
  Future<void> aggiorna(
    int assignmentId,
    AggiornaOreRequest request,
  ) async {
    final edizioneId = arg;
    await _repo.aggiornaOreAssegnate(edizioneId, assignmentId, request);
    ref.invalidateSelf();
  }
}

/// Provider per le assegnazioni di un'edizione: family parametrizzato per edizioneId.
final edizioneAssignmentsProvider = AsyncNotifierProvider.family<
    EdizioneAssignmentsNotifier, List<DocenteModuloResponse>, int>(
  EdizioneAssignmentsNotifier.new,
);

// ============================================================
// Studenti Notifier (tab Studenti)
// ============================================================

/// Notifier per gli studenti iscritti a una specifica edizione.
/// Espone metodi iscriviStudente() e disiscrivi() per la gestione delle iscrizioni.
class EdizioneStudentiNotifier
    extends FamilyAsyncNotifier<List<IscrizioneEdizioneResponse>, int> {
  late IEdizioneRepository _repo;

  /// Carica le iscrizioni attive all'edizione [edizioneId].
  @override
  Future<List<IscrizioneEdizioneResponse>> build(int edizioneId) async {
    _repo = ref.watch(edizioneRepositoryProvider);
    final iscrizioni = await _repo.ottieniIscrizioni(edizioneId);
    return iscrizioni
        .where((i) => i.stato.toUpperCase() == 'ATTIVA')
        .toList();
  }

  /// Iscrive uno studente all'edizione e ricarica la lista.
  Future<void> iscriviStudente(IscrizioneRequest request) async {
    final edizioneId = arg;
    await _repo.iscriviStudente(edizioneId, request);
    ref.invalidateSelf();
  }

  /// Disiscrive uno studente (stato: RITIRATO) e ricarica la lista.
  Future<void> disiscrivi(int iscrizioneId) async {
    await _repo.aggiornaStatoIscrizione(
      iscrizioneId,
      const AggiornaStatoIscrizioneRequest(
        stato: StatoIscrizione.ritirato,
        motivoFine: 'Disiscrizione manuale',
      ),
    );
    ref.invalidateSelf();
  }
}

/// Provider per gli studenti di un'edizione: family parametrizzato per edizioneId.
final edizioneStudentiProvider = AsyncNotifierProvider.family<
    EdizioneStudentiNotifier, List<IscrizioneEdizioneResponse>, int>(
  EdizioneStudentiNotifier.new,
);

// ============================================================
// Docenti Notifier (tab Docenti)
// ============================================================

/// Notifier per i docenti assegnati a una specifica edizione con totale ore.
class EdizioneDocentiNotifier
    extends FamilyAsyncNotifier<List<DocenteConTotaleOreResponse>, int> {
  /// Carica i docenti con totale ore assegnate per l'edizione [edizioneId].
  @override
  Future<List<DocenteConTotaleOreResponse>> build(int edizioneId) async {
    final repo = ref.watch(edizioneRepositoryProvider);
    return repo.ottieniDocentiConOre(edizioneId);
  }
}

/// Provider per i docenti di un'edizione: family parametrizzato per edizioneId.
final edizioneDocentiProvider = AsyncNotifierProvider.family<
    EdizioneDocentiNotifier, List<DocenteConTotaleOreResponse>, int>(
  EdizioneDocentiNotifier.new,
);
