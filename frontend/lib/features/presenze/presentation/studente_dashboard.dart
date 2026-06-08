import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/presenze/domain/studente_viewmodel.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/shared/widgets/stage_progress_card.dart';

/// Dashboard per ROLE_STUDENTE.
///
/// Prossima lezione, circolari non lette, badge chat.
/// Layout differenziato Anno 1 (senza Stage) vs Anno 2 (con StageProgressCard).
class StudenteDashboard extends ConsumerWidget {
  const StudenteDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vmAsync = ref.watch(studenteViewModelProvider);
    final stageListAsync = ref.watch(stageListProvider);

    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Prossima lezione
              if (vm.prossimalezione != null) ...[
                Text(
                  'Prossima lezione',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                ShadCard(
                  child: ListTile(
                    leading: const Icon(Icons.event, color: Colors.blue),
                    title: Text(vm.prossimalezione!.argomento),
                    subtitle: Text(
                      '${vm.prossimalezione!.data} • '
                      '${vm.prossimalezione!.moduloNome}',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Circolari non lette
              if (vm.circolariNonLette.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Circolari recenti',
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                    TextButton(
                      onPressed: () =>
                          context.go(RouteConstants.studenteCircolari),
                      child: const Text('Vedi tutte'),
                    ),
                  ],
                ),
                ...vm.circolariNonLette.map(
                  (c) => ListTile(
                    leading: const Icon(Icons.announcement, color: Colors.orange),
                    title: Text(c.titolo, overflow: TextOverflow.ellipsis),
                    subtitle: Text(DateFormatter.fromIso(c.dataPubblicazione)),
                    dense: true,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Stage (solo Anno 2)
              if (vm.haStage)
                stageListAsync.when(
                  data: (stages) {
                    final attivo = stages.where((s) => s.stato == 'ATTIVO').firstOrNull;
                    return attivo != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Il tuo stage',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 8),
                              StageProgressCard(
                                stage: attivo,
                                oreSvolte: attivo.oreEffettuate ?? 0,
                                onTap: () => context
                                    .go(RouteConstants.studenteStage),
                              ),
                            ],
                          )
                        : const SizedBox.shrink();
                  },
                  loading: () => const LinearProgressIndicator(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
            ],
          ),
        ),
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
