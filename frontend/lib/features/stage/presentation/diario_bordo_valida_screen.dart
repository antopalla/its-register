import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/stage/domain/diario_bordo_provider.dart';
import 'package:frontend/shared/models/request/valida_diario_bordo_request.dart';
import 'package:frontend/shared/models/response/tutor_az_diario_entry_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata validazione diario di bordo per ROLE_TUTOR_AZ.
///
/// Lista voci con badge stato. Form validazione con campo osservazioni.
class DiarioBordoValidaScreen extends ConsumerWidget {
  const DiarioBordoValidaScreen({super.key, required this.stageId});

  final int stageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diarioAsync = ref.watch(tutorAzDiarioProvider(stageId));

    return Scaffold(
      appBar: AppBar(title: const Text('Diario di Bordo')),
      body: WebContentArea(
        child: diarioAsync.when(
          data: (voci) {
            if (voci.isEmpty) {
              return const Center(child: Text('Nessuna voce nel diario'));
            }

            final daValidare = voci.where(_isDaValidare).toList();
            final storico = voci.where((voce) => !_isDaValidare(voce)).toList();

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _Section(
                  title: 'Da validare',
                  subtitle:
                      'Voci ancora aperte al controllo del tutor aziendale.',
                  emptyLabel: 'Nessuna voce in attesa di validazione.',
                  entries: daValidare,
                  onValida: (voce) =>
                      _mostraFormValidazione(context, ref, voce),
                ),
                const SizedBox(height: 20),
                _Section(
                  title: 'Storico',
                  subtitle:
                      'Voci gia consolidate e consultabili in sola lettura.',
                  emptyLabel: 'Nessuna voce nello storico.',
                  entries: storico,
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
      ),
    );
  }

  bool _isDaValidare(TutorAzDiarioEntryResponse voce) =>
      voce.stato.toUpperCase() != 'VALIDATO';

  Future<void> _mostraFormValidazione(
    BuildContext context,
    WidgetRef ref,
    TutorAzDiarioEntryResponse voce,
  ) async {
    final osservazioniCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Valida voce diario'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Data: ${voce.data}'),
            const SizedBox(height: 8),
            Text('Contenuto: ${voce.contenuto}'),
            const SizedBox(height: 12),
            TextField(
              controller: osservazioniCtrl,
              decoration: const InputDecoration(
                labelText: 'Osservazioni (opzionale)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Annulla'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Valida', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (ok == true && context.mounted) {
      try {
        await ref
            .read(tutorAzDiarioProvider(stageId).notifier)
            .valida(
              voce.id,
              ValidaDiarioBordoRequest(
                osservazioni: osservazioniCtrl.text.isEmpty
                    ? null
                    : osservazioniCtrl.text,
              ),
            );
      } catch (e) {
        if (context.mounted) {
          AppSnackbar.showError(context, e);
        }
      } finally {
        osservazioniCtrl.dispose();
      }
    } else {
      osservazioniCtrl.dispose();
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.subtitle,
    required this.emptyLabel,
    required this.entries,
    this.onValida,
  });

  final String title;
  final String subtitle;
  final String emptyLabel;
  final List<TutorAzDiarioEntryResponse> entries;
  final ValueChanged<TutorAzDiarioEntryResponse>? onValida;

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
          if (entries.isEmpty)
            Text(emptyLabel, style: Theme.of(context).textTheme.bodySmall)
          else
            ...entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _TutorDiarioTile(
                  voce: entry,
                  onValida: onValida == null ? null : () => onValida!(entry),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TutorDiarioTile extends StatelessWidget {
  const _TutorDiarioTile({required this.voce, this.onValida});

  final TutorAzDiarioEntryResponse voce;
  final VoidCallback? onValida;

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

  @override
  Widget build(BuildContext context) {
    final color = _coloreStato(voce.stato);
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  voce.data,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              ShadBadge(
                backgroundColor: color,
                child: Text(
                  voce.stato,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(voce.contenuto),
          if (voce.osservazioni != null && voce.osservazioni!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'Osservazioni: ${voce.osservazioni}',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
            ),
          ],
          if (onValida != null) ...[
            const SizedBox(height: 14),
            ShadButton(onPressed: onValida, child: const Text('Valida')),
          ],
        ],
      ),
    );
  }
}
