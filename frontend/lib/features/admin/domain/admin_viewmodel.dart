import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/lezioni_stats_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/features/export/domain/export_job_provider.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato aggregato della dashboard Admin.
class AdminDashboardState {
  final int edizioniAttive;
  final int totaleStudenti;
  final bool exportInCorso;

  /// Numero di lezioni in stato PIANIFICATA nelle edizioni attive.
  final int lezioniPianificate;

  /// Numero di lezioni in stato IN_CORSO nelle edizioni attive.
  final int lezioniInCorso;

  /// Numero di lezioni in stato COMPLETATA nelle edizioni attive.
  final int lezioniCompletate;

  const AdminDashboardState({
    required this.edizioniAttive,
    required this.totaleStudenti,
    required this.exportInCorso,
    required this.lezioniPianificate,
    required this.lezioniInCorso,
    required this.lezioniCompletate,
  });
}

/// ViewModel dashboard Admin: estende BaseViewModel (ereditarietà OOP).
///
/// Aggrega dati da più provider per i contatori della dashboard.
class AdminViewModel extends BaseViewModel<AdminDashboardState> {
  /// Aggrega edizioni, utenti, stato export e statistiche lezioni per la dashboard admin.
  @override
  Future<AdminDashboardState> build() async {
    final edizioni = await ref.watch(edizioniProvider.future);
    final utenti = await ref.watch(utentiProvider.future);
    final exportMap = ref.watch(exportAllProvider).valueOrNull;
    final stats = await ref.watch(adminLezioniStatsProvider.future);

    final exportInCorso = exportMap != null &&
        exportMap.values.any((v) {
          final s = v.valueOrNull?.stato;
          return s == 'PENDING' || s == 'RUNNING';
        });

    return AdminDashboardState(
      edizioniAttive: edizioni.where((e) => e.stato == 'ATTIVA').length,
      totaleStudenti:
          utenti.where((u) => u.ruolo == 'STUDENTE' && u.attivo).length,
      exportInCorso: exportInCorso,
      lezioniPianificate: stats.pianificate,
      lezioniInCorso: stats.inCorso,
      lezioniCompletate: stats.completate,
    );
  }
}

/// Provider per la dashboard admin.
final adminViewModelProvider =
    AsyncNotifierProvider<AdminViewModel, AdminDashboardState>(
  AdminViewModel.new,
);
