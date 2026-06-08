import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/admin/domain/admin_viewmodel.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Dashboard principale per ROLE_ADMIN.
///
/// Riepilogo in 2 righe di 3 card:
/// - Riga 1: edizioni attive, studenti totali, export in corso
/// - Riga 2: lezioni pianificate, in corso, completate
class AdminDashboard extends ConsumerWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vmAsync = ref.watch(adminViewModelProvider);

    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => _buildContent(context, vm),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  AppSnackbar.messageFor(e),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.error),
                ),
              ),
              ShadButton(
                onPressed: () => ref.invalidate(adminViewModelProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, AdminDashboardState vm) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Panoramica',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          // Riga 1: edizioni, studenti, export
          Row(
            children: [
              Expanded(
                child: _ContatoreCard(
                  icona: Icons.school,
                  titolo: 'Edizioni attive',
                  valore: '${vm.edizioniAttive}',
                  colore: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ContatoreCard(
                  icona: Icons.people,
                  titolo: 'Studenti',
                  valore: '${vm.totaleStudenti}',
                  colore: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ContatoreCard(
                  icona: Icons.download,
                  titolo: 'Export',
                  valore: vm.exportInCorso ? 'In corso' : 'Nessuno',
                  colore: vm.exportInCorso ? Colors.orange : Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Riga 2: lezioni per stato
          Row(
            children: [
              Expanded(
                child: _ContatoreCard(
                  icona: Icons.event_note_outlined,
                  titolo: 'Lezioni pianificate',
                  valore: '${vm.lezioniPianificate}',
                  colore: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ContatoreCard(
                  icona: Icons.play_circle_outline,
                  titolo: 'Lezioni in corso',
                  valore: '${vm.lezioniInCorso}',
                  colore: Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ContatoreCard(
                  icona: Icons.check_circle_outline,
                  titolo: 'Lezioni completate',
                  valore: '${vm.lezioniCompletate}',
                  colore: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContatoreCard extends StatelessWidget {
  const _ContatoreCard({
    required this.icona,
    required this.titolo,
    required this.valore,
    required this.colore,
  });

  final IconData icona;
  final String titolo;
  final String valore;
  final Color colore;

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icona, color: colore, size: 24),
          const SizedBox(height: 4),
          Text(
            valore,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colore,
                ),
          ),
          Text(
            titolo,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
        ],
      ),
    );
  }
}
