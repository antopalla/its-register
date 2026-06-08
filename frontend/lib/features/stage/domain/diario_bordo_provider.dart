import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/stage/domain/i_diario_bordo_repository.dart';
import 'package:frontend/features/stage/domain/stage_repository_providers.dart';
import 'package:frontend/shared/models/request/diario_bordo_request.dart';
import 'package:frontend/shared/models/request/valida_diario_bordo_request.dart';
import 'package:frontend/shared/models/response/diario_bordo_response.dart';
import 'package:frontend/shared/models/response/tutor_az_diario_entry_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per le voci del diario di bordo dello stage.
class DiarioBordoNotifier extends BaseViewModel<List<DiarioBordoResponse>> {
  late IDiarioBordoRepository _repo;
  int? _stageId;

  int? get stageIdCorrente => _stageId;

  /// Inizializza il provider con lista vuota; caricare con [caricaPerStage].
  @override
  Future<List<DiarioBordoResponse>> build() async {
    _repo = ref.watch(diarioBordoRepositoryProvider);
    if (_stageId == null) return [];
    return _repo.ottieniMio(_stageId!);
  }

  /// Imposta lo stage corrente e invalida per ricaricare le voci.
  void caricaPerStage(int stageId) {
    if (_stageId == stageId) return;
    _stageId = stageId;
    ref.invalidateSelf();
  }

  /// Pulisce il binding allo stage corrente quando lo studente non ha stage attivo.
  void reset() {
    if (_stageId == null) return;
    _stageId = null;
    ref.invalidateSelf();
  }

  /// Inserisce una voce con aggiornamento ottimistico.
  Future<void> inserisci(int stageId, DiarioBordoRequest request) async {
    _stageId = stageId;
    state = const AsyncLoading<List<DiarioBordoResponse>>().copyWithPrevious(
      state,
    );
    state = await AsyncValue.guard(() async {
      final nuova = await _repo.inserisci(stageId, request);
      return [nuova, ...(state.valueOrNull ?? [])];
    });
  }

  /// Valida la voce di diario [id] aggiornando ottimisticamente la lista.
  Future<void> valida(int id, ValidaDiarioBordoRequest request) async {
    state = const AsyncLoading<List<DiarioBordoResponse>>().copyWithPrevious(
      state,
    );
    state = await AsyncValue.guard(() async {
      final validata = await _repo.valida(id, request);
      final lista = await future;
      return lista.map((v) => v.id == id ? validata : v).toList();
    });
  }
}

/// Provider per la gestione del diario di bordo.
final diarioBordoProvider =
    AsyncNotifierProvider<DiarioBordoNotifier, List<DiarioBordoResponse>>(
      DiarioBordoNotifier.new,
    );

/// Notifier family per la consultazione del diario dal punto di vista Tutor Aziendale.
class TutorAzDiarioNotifier
    extends FamilyAsyncNotifier<List<TutorAzDiarioEntryResponse>, int> {
  late IDiarioBordoRepository _repo;

  /// Carica le voci tutor-specifiche per lo stage [stageId].
  @override
  Future<List<TutorAzDiarioEntryResponse>> build(int stageId) async {
    _repo = ref.watch(diarioBordoRepositoryProvider);
    return _repo.ottieniPerTutorAziendale(stageId);
  }

  /// Valida una voce e ricarica la lista per riallinearsi al backend.
  Future<void> valida(int id, ValidaDiarioBordoRequest request) async {
    await _repo.valida(id, request);
    ref.invalidateSelf();
    await future;
  }
}

/// Provider family per la consultazione tutor del diario di bordo.
final tutorAzDiarioProvider =
    AsyncNotifierProvider.family<
      TutorAzDiarioNotifier,
      List<TutorAzDiarioEntryResponse>,
      int
    >(TutorAzDiarioNotifier.new);
