import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/voti/domain/i_voto_repository.dart';
import 'package:frontend/features/voti/domain/voti_repository_providers.dart';
import 'package:frontend/shared/models/request/voto_request.dart';
import 'package:frontend/shared/models/response/voto_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Notifier per i voti di uno studente con inserimento ottimistico.
class VotiNotifier extends BaseViewModel<List<VotoResponse>> {
  late IVotoRepository _repo;
  int? _studenteId;

  /// Inizializza il provider con lista vuota; caricare con [caricaPerStudente].
  @override
  Future<List<VotoResponse>> build() async {
    _repo = ref.watch(votoRepositoryProvider);
    if (_studenteId == null) return [];
    return _repo.ottieniPerStudente(_studenteId!);
  }

  /// Imposta lo studente corrente e invalida per ricaricare i voti.
  void caricaPerStudente(int studenteId) {
    _studenteId = studenteId;
    ref.invalidateSelf();
  }

  /// Inserisce voto con aggiornamento ottimistico.
  Future<void> inserisci(VotoRequest request) async {
    state = const AsyncLoading<List<VotoResponse>>().copyWithPrevious(state);
    state = await AsyncValue.guard(() async {
      final nuovo = await _repo.inserisci(request);
      return [nuovo, ...(state.valueOrNull ?? [])];
    });
  }
}

/// Provider per la gestione dei voti per studente.
final votiProvider =
    AsyncNotifierProvider<VotiNotifier, List<VotoResponse>>(VotiNotifier.new);
