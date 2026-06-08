import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/stage/domain/tutor_aziendale_viewmodel.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/shared/widgets/stage_progress_card.dart';

/// Dashboard per ROLE_TUTOR_AZ.
///
/// Lista studenti in stage con StageProgressCard.
/// Badge presenze da firmare e diario da validare.
class TutorAzDashboard extends ConsumerWidget {
  const TutorAzDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vmAsync = ref.watch(tutorAziendaleViewModelProvider);

    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard Tutor Aziendale',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _BadgeContatore(
                    valore: vm.presenzeDaFirmare,
                    etichetta: 'Presenze da firmare',
                    colore: Colors.orange,
                  ),
                  const SizedBox(width: 12),
                  _BadgeContatore(
                    valore: vm.diariDaValidare,
                    etichetta: 'Diari da validare',
                    colore: Colors.blue,
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text(
                'Stage attivi',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              if (vm.stageAttivi.isEmpty)
                ShadCard(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'Nessuno stage attivo disponibile al momento.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                ...vm.stageAttivi.map(
                  (s) => StageProgressCard(
                    stage: s,
                    oreSvolte: s.oreEffettuate ?? 0,
                    onTap: () =>
                        context.push(RouteConstants.tutorAzStageDetail(s.id)),
                  ),
                ),
            ],
          ),
        ),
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
                onPressed: () =>
                    ref.invalidate(tutorAziendaleViewModelProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BadgeContatore extends StatelessWidget {
  const _BadgeContatore({
    required this.valore,
    required this.etichetta,
    required this.colore,
  });

  final int valore;
  final String etichetta;
  final Color colore;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ShadCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$valore',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: colore,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(etichetta, style: TextStyle(color: colore, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
