import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/stage/domain/i_stage_repository.dart';
import 'package:frontend/features/stage/domain/stage_repository_providers.dart';
import 'package:frontend/shared/models/request/presenza_stage_request.dart';
import 'package:frontend/shared/models/request/stage_request.dart';
import 'package:frontend/shared/models/response/presenza_stage_response.dart';
import 'package:frontend/shared/models/response/stage_detail_response.dart';
import 'package:frontend/shared/models/response/stage_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Provider per lo stage selezionato correntemente (tutor az o studente).
final stageSelezionatoProvider = StateProvider<int?>((ref) => null);

/// Notifier per lo stage corrente con CRUD e gestione presenze.
class StageNotifier extends BaseViewModel<StageResponse?> {
  late IStageRepository _repo;

  /// Inizializza il provider senza stage selezionato.
  @override
  Future<StageResponse?> build() async {
    _repo = ref.watch(stageRepositoryProvider);
    return null;
  }

  /// Crea un nuovo stage e imposta lo stato corrente.
  Future<StageResponse> crea(StageRequest request) async {
    final stage = await _repo.crea(request);
    state = AsyncData(stage);
    return stage;
  }

  /// Aggiorna lo stato dello stage [id] al valore [nuovoStato].
  Future<void> aggiornaStato(int id, String nuovoStato) async {
    state = const AsyncLoading<StageResponse?>().copyWithPrevious(state);
    state = await AsyncValue.guard(() => _repo.aggiornaStato(id, nuovoStato));
  }

  /// Registra la presenza per lo stage [stageId].
  Future<PresenzaStageResponse> registraPresenza(
    int stageId,
    PresenzaStageRequest request,
  ) => _repo.registraPresenza(stageId, request);
}

/// Provider per lo stage corrente.
final stageProvider = AsyncNotifierProvider<StageNotifier, StageResponse?>(
  StageNotifier.new,
);

/// Notifier per la lista degli stage dell'utente corrente.
class StageListNotifier extends BaseViewModel<List<StageResponse>> {
  late IStageRepository _repo;

  /// Carica la lista degli stage dell'utente corrente dal server.
  @override
  Future<List<StageResponse>> build() async {
    _repo = ref.watch(stageRepositoryProvider);
    return _repo.ottieniMiei();
  }
}

/// Provider per la lista stage dell'utente corrente.
final stageListProvider =
    AsyncNotifierProvider<StageListNotifier, List<StageResponse>>(
      StageListNotifier.new,
    );

/// Notifier family per il dettaglio backend-driven di uno stage.
class StageDetailNotifier
    extends FamilyAsyncNotifier<StageDetailResponse, int> {
  /// Carica il dettaglio dedicato dello stage [stageId].
  @override
  Future<StageDetailResponse> build(int stageId) {
    final repo = ref.watch(stageRepositoryProvider);
    return repo.ottieniDettaglio(stageId);
  }
}

/// Provider del dettaglio stage per stageId.
final stageDetailProvider =
    AsyncNotifierProvider.family<StageDetailNotifier, StageDetailResponse, int>(
      StageDetailNotifier.new,
    );

/// Notifier family per la lista presenze di uno stage.
class StagePresenzeNotifier
    extends FamilyAsyncNotifier<List<PresenzaStageResponse>, int> {
  @override
  Future<List<PresenzaStageResponse>> build(int stageId) {
    final repo = ref.watch(stageRepositoryProvider);
    return repo.ottieniPresenze(stageId);
  }
}

/// Provider della lista presenze per stageId.
final stagePresenzeProvider =
    AsyncNotifierProvider.family<StagePresenzeNotifier, List<PresenzaStageResponse>, int>(
      StagePresenzeNotifier.new,
    );
