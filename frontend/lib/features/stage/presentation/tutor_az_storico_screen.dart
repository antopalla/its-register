import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Landing page archivio Tutor Aziendale per diari e presenze.
class TutorAzStoricoScreen extends ConsumerWidget {
  const TutorAzStoricoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stageAsync = ref.watch(stageListProvider);

    return WebContentArea(
      child: stageAsync.when(
        data: (stages) {
          final archived = stages
              .where((stage) => stage.stato.toUpperCase() != 'ATTIVO')
              .toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Storico',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(height: 20),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _StoricoCard(
                    title: 'Storico diari',
                    subtitle:
                        'Consulta i diari dei stage gia chiusi o non piu attivi.',
                    actionLabel: 'Apri diari',
                    onPressed: () => context.go(RouteConstants.tutorAzDiario),
                  ),
                  _StoricoCard(
                    title: 'Storico presenze',
                    subtitle:
                        'Bridge read-only verso gli stage archiviati. La firma completa arriva nella fase successiva.',
                    actionLabel: 'Apri stage archiviati',
                    onPressed: () => context.go(RouteConstants.tutorAzStage),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ShadCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stage archiviati',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (archived.isEmpty)
                      const Text('Nessuno stage archiviato disponibile.')
                    else
                      ...archived.map(
                        (stage) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            '${stage.studenteNome} ${stage.studenteCognome} • ${stage.aziendaNome} • ${stage.stato}',
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              AppSnackbar.messageFor(e),
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
      ),
    );
  }
}

class _StoricoCard extends StatelessWidget {
  const _StoricoCard({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: ShadCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            ShadButton.outline(onPressed: onPressed, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
