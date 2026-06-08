import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/shared/models/response/stage_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Root screen diario per il Tutor Aziendale con scelta stage.
class TutorAzDiarioScreen extends ConsumerWidget {
  const TutorAzDiarioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stageAsync = ref.watch(stageListProvider);

    return WebContentArea(
      child: stageAsync.when(
        data: (stages) {
          final active = stages
              .where((stage) => stage.stato == 'ATTIVO')
              .toList();
          final archived = stages
              .where((stage) => stage.stato != 'ATTIVO')
              .toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Diario di bordo',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(height: 20),
              _StageSelectorSection(
                title: 'Stage attivi',
                subtitle: 'Accesso diretto ai diari in corso.',
                stages: active,
                emptyLabel: 'Nessuno stage attivo disponibile.',
              ),
              const SizedBox(height: 20),
              _StageSelectorSection(
                title: 'Archivio stage',
                subtitle:
                    'Consultazione storico per stage completati o interrotti.',
                stages: archived,
                emptyLabel: 'Nessuno stage in archivio.',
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

class _StageSelectorSection extends StatelessWidget {
  const _StageSelectorSection({
    required this.title,
    required this.subtitle,
    required this.stages,
    required this.emptyLabel,
  });

  final String title;
  final String subtitle;
  final List<StageResponse> stages;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    return ShadCard(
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
          const SizedBox(height: 6),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 14),
          if (stages.isEmpty)
            Text(emptyLabel, style: Theme.of(context).textTheme.bodySmall)
          else
            ...stages.map(
              (stage) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ShadCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${stage.studenteNome} ${stage.studenteCognome}',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(stage.aziendaNome),
                          ],
                        ),
                      ),
                      ShadButton.outline(
                        onPressed: () => context.push(
                          RouteConstants.tutorAzDiarioStage(stage.id),
                        ),
                        child: const Text('Apri diario'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
