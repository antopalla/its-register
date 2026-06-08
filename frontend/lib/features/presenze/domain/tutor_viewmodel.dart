import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato aggregato della dashboard Tutor.
class TutorDashboardState {
  final List<LezioneResponse> lezioniOggi;
  final bool haAlertAssenze;

  const TutorDashboardState({
    required this.lezioniOggi,
    required this.haAlertAssenze,
  });
}

/// ViewModel dashboard Tutor: estende BaseViewModel (ereditarietà OOP).
class TutorViewModel extends BaseViewModel<TutorDashboardState> {
  /// Aggrega lezioni di oggi e stato alert assenze per la dashboard tutor.
  @override
  Future<TutorDashboardState> build() async {
    final lezioni = await ref.watch(lezioniProvider.future);
    final oggi = DateTime.now().toIso8601String().substring(0, 10);

    return TutorDashboardState(
      lezioniOggi: lezioni.where((l) => l.data == oggi).toList()
        ..sort((a, b) => a.orarioInizio.hour.compareTo(b.orarioInizio.hour)),
      haAlertAssenze: false, // aggiornato da notificheProvider
    );
  }
}

/// Provider per la dashboard tutor.
final tutorViewModelProvider =
    AsyncNotifierProvider<TutorViewModel, TutorDashboardState>(
  TutorViewModel.new,
);
