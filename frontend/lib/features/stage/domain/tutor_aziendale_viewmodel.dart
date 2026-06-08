import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/features/stage/domain/stage_repository_providers.dart';
import 'package:frontend/shared/models/response/stage_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato aggregato della dashboard TutorAziendale.
class TutorAziendaleDashboardState {
  final List<StageResponse> stageAttivi;
  final int presenzeDaFirmare;
  final int diariDaValidare;

  const TutorAziendaleDashboardState({
    required this.stageAttivi,
    required this.presenzeDaFirmare,
    required this.diariDaValidare,
  });
}

/// ViewModel dashboard TutorAziendale: estende BaseViewModel (ereditarietà OOP).
class TutorAziendaleViewModel
    extends BaseViewModel<TutorAziendaleDashboardState> {
  /// Aggrega stage attivi e contatori presenze/diario per la dashboard tutor aziendale.
  @override
  Future<TutorAziendaleDashboardState> build() async {
    final stageList = await ref.watch(stageListProvider.future);
    final counters = await ref
        .watch(stageRepositoryProvider)
        .ottieniDashboardTutorAziendale();
    final attivi = stageList.where((s) => s.stato == 'ATTIVO').toList();

    return TutorAziendaleDashboardState(
      stageAttivi: attivi,
      presenzeDaFirmare: counters.presenzeDaFirmare,
      diariDaValidare: counters.diariDaValidare,
    );
  }
}

/// Provider per la dashboard tutor aziendale.
final tutorAziendaleViewModelProvider =
    AsyncNotifierProvider<
      TutorAziendaleViewModel,
      TutorAziendaleDashboardState
    >(TutorAziendaleViewModel.new);
