import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/presenze/domain/tutor_viewmodel.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/shared/widgets/stato_lezione_chip.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';

/// Dashboard principale per ROLE_TUTOR.
///
/// Card lezioni del giorno ordinate per orario con StatoLezioneChip.
/// Alert soglia assenze. Badge notifiche e chat.
class TutorDashboard extends ConsumerWidget {
  const TutorDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vmAsync = ref.watch(tutorViewModelProvider);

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
                onPressed: () => ref.invalidate(tutorViewModelProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, TutorDashboardState vm) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (vm.haAlertAssenze)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.shade300),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.orange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Alcuni studenti hanno superato la soglia di assenze.',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
          Text(
            'Lezioni di oggi',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          if (vm.lezioniOggi.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('Nessuna lezione per oggi'),
              ),
            )
          else
            ...vm.lezioniOggi.map(
              (l) => _LezioneCard(lezione: l),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.go(RouteConstants.tutorCalendario),
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Calendario'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.go(RouteConstants.tutorRegistro),
                  icon: const Icon(Icons.list_alt),
                  label: const Text('Registro'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LezioneCard extends StatelessWidget {
  const _LezioneCard({required this.lezione});
  final LezioneResponse lezione;

  String _formatOrario(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  StatoLezione get _stato => StatoLezione.fromString(lezione.stato);

  @override
  Widget build(BuildContext context) {
    final stato = _stato;
    return ShadCard(
      padding: const EdgeInsets.all(12),
      child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lezione.argomento,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_formatOrario(lezione.orarioInizio)} - '
                    '${_formatOrario(lezione.orarioFine)} • '
                    '${lezione.moduloNome}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            StatoLezioneChip(stato: stato),
          ],
        ),
    );
  }
}
