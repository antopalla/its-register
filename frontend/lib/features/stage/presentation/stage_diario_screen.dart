import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/features/stage/domain/diario_bordo_provider.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/shared/models/request/diario_bordo_request.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/shared/widgets/stage_progress_card.dart';

/// Schermata stage + diario di bordo per ROLE_STUDENTE Anno 2.
///
/// Scheda Stage con StageProgressCard.
/// Form diario giornaliero. Lista voci con stato e osservazioni TutorAziendale.
class StageDiarioScreen extends ConsumerStatefulWidget {
  const StageDiarioScreen({super.key});

  @override
  ConsumerState<StageDiarioScreen> createState() => _StageDiarioScreenState();
}

class _StageDiarioScreenState extends ConsumerState<StageDiarioScreen> {
  final _attivitaCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _attivitaCtrl.dispose();
    super.dispose();
  }

  Future<void> _inserisciDiario(int stageId) async {
    if (_attivitaCtrl.text.trim().isEmpty) return;
    setState(() => _loading = true);
    try {
      await ref
          .read(diarioBordoProvider.notifier)
          .inserisci(
            stageId,
            DiarioBordoRequest(
              data: DateTime.now().toIso8601String().substring(0, 10),
              attivita: _attivitaCtrl.text.trim(),
            ),
          );
      _attivitaCtrl.clear();
      if (mounted) {
        AppSnackbar.showSuccess(context, 'Voce aggiunta al diario');
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final stageListAsync = ref.watch(stageListProvider);
    final diarioAsync = ref.watch(diarioBordoProvider);
    final diarioNotifier = ref.read(diarioBordoProvider.notifier);

    return WebContentArea(
      child: stageListAsync.when(
        data: (stages) {
          final stage = stages.where((s) => s.stato == 'ATTIVO').firstOrNull;
          if (stage == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              diarioNotifier.reset();
            });
            return const Center(child: Text('Nessuno stage attivo'));
          }
          if (diarioNotifier.stageIdCorrente != stage.id) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              diarioNotifier.caricaPerStage(stage.id);
            });
          }
          return Column(
            children: [
              // Scheda stage
              Padding(
                padding: const EdgeInsets.all(16),
                child: StageProgressCard(stage: stage, oreSvolte: stage.oreEffettuate ?? 0),
              ),
              // Form inserimento diario
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _attivitaCtrl,
                        decoration: const InputDecoration(
                          hintText: 'Descrivi le attività di oggi...',
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 2,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: _loading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.send),
                      onPressed: _loading
                          ? null
                          : () => _inserisciDiario(stage.id),
                    ),
                  ],
                ),
              ),
              const Divider(),
              // Lista voci diario
              Expanded(
                child: diarioAsync.when(
                  data: (voci) {
                    if (voci.isEmpty) {
                      return const Center(
                        child: Text('Nessuna voce nel diario'),
                      );
                    }
                    return ListView.builder(
                      itemCount: voci.length,
                      itemBuilder: (ctx, i) => ListTile(
                        leading: Icon(
                          Icons.book,
                          color: _coloreStato(voci[i].stato),
                        ),
                        title: Text(
                          voci[i].attivita,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(DateFormatter.fromIso(voci[i].data)),
                            if (voci[i].osservazioni != null)
                              Text(
                                'Osservazioni: ${voci[i].osservazioni}',
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                        trailing: ShadBadge(
                          backgroundColor: _coloreStato(voci[i].stato),
                          child: Text(
                            voci[i].stato,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  error: (e, _) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        AppSnackbar.messageFor(e),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error),
                      ),
                    ),
                  ),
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

  Color _coloreStato(String stato) {
    switch (stato.toUpperCase()) {
      case 'VALIDATO':
        return Colors.green;
      case 'INVIATO':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
