import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/circolari/domain/circolari_provider.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato aggregato della dashboard Studente.
/// Layout differenziato per Anno 1 (senza Stage) vs Anno 2 (con StageProgressCard).
class StudenteDashboardState {
  final LezioneResponse? prossimalezione;
  final List<CircolareResponse> circolariNonLette;
  final bool haStage; // true solo Anno 2 con stage ATTIVO

  const StudenteDashboardState({
    required this.prossimalezione,
    required this.circolariNonLette,
    required this.haStage,
  });
}

/// ViewModel dashboard Studente: estende BaseViewModel (ereditarietà OOP).
class StudenteViewModel extends BaseViewModel<StudenteDashboardState> {
  /// Aggrega prossima lezione, circolari non lette e stato stage per la dashboard studente.
  @override
  Future<StudenteDashboardState> build() async {
    final lezioni = await ref.watch(lezioniProvider.future);
    final circolari = await ref.watch(circolariProvider.future);
    final oggi = DateTime.now().toIso8601String().substring(0, 10);

    final future = lezioni
        .where((l) => l.data.compareTo(oggi) >= 0 && l.stato != 'COMPLETATA')
        .toList()
      ..sort((a, b) => a.data.compareTo(b.data));

    // Controlla se lo studente ha uno stage attivo
    bool haStage = false;
    try {
      final stageList = await ref.watch(stageListProvider.future);
      haStage = stageList.any((s) => s.stato == 'ATTIVO');
    } catch (_) {
      haStage = false;
    }

    return StudenteDashboardState(
      prossimalezione: future.isNotEmpty ? future.first : null,
      circolariNonLette: circolari.take(3).toList(),
      haStage: haStage,
    );
  }
}

/// Provider per la dashboard studente.
final studenteViewModelProvider =
    AsyncNotifierProvider<StudenteViewModel, StudenteDashboardState>(
  StudenteViewModel.new,
);
