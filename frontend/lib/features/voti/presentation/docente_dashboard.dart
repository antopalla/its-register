import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/voti/domain/docente_viewmodel.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/stato_lezione_chip.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Dashboard per ROLE_DOCENTE con focus operativo su lezioni e circolari.
class DocenteDashboard extends ConsumerWidget {
  const DocenteDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vmAsync = ref.watch(docenteViewModelProvider);

    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DashboardSection(
                title: 'Lezioni future',
                child: vm.lezioniFuture.isEmpty
                    ? const _SectionEmptyState(message: 'Non ci sono lezioni')
                    : Column(
                        children: vm.lezioniFuture
                            .map((lezione) => _LezioneDocCard(lezione: lezione))
                            .toList(),
                      ),
              ),
              const SizedBox(height: 24),
              _DashboardSection(
                title: 'Lezioni passate',
                child: vm.lezioniPassate.isEmpty
                    ? const _SectionEmptyState(message: 'Non ci sono lezioni')
                    : Column(
                        children: vm.lezioniPassate
                            .map((lezione) => _LezioneDocCard(lezione: lezione))
                            .toList(),
                      ),
              ),
              const SizedBox(height: 24),
              _DashboardSection(
                title: 'Circolari recenti',
                child: vm.circolariRecenti.isEmpty
                    ? const _SectionEmptyState(
                        message: 'Non ci sono circolari recenti',
                      )
                    : Column(
                        children: vm.circolariRecenti
                            .map(
                              (circolare) =>
                                  _CircolarePreviewCard(circolare: circolare),
                            )
                            .toList(),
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
                onPressed: () => ref.invalidate(docenteViewModelProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

class _SectionEmptyState extends StatelessWidget {
  const _SectionEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
    );
  }
}

class _LezioneDocCard extends StatelessWidget {
  const _LezioneDocCard({required this.lezione});

  final LezioneResponse lezione;

  String _formatOrario(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  StatoLezione get _stato => StatoLezione.fromString(lezione.stato);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ShadCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    lezione.argomento,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                StatoLezioneChip(stato: _stato),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${DateFormatter.fromIso(lezione.data)} • ${_formatOrario(lezione.orarioInizio)}-'
              '${_formatOrario(lezione.orarioFine)} • ${lezione.moduloNome}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => context.push(
                RouteConstants.docenteGestioneLezione(lezione.id),
              ),
              icon: const Icon(Icons.edit, size: 14),
              label: const Text('Gestisci'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircolarePreviewCard extends StatelessWidget {
  const _CircolarePreviewCard({required this.circolare});

  final CircolareResponse circolare;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ShadCard(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          leading: const Icon(Icons.announcement_outlined),
          title: Text(circolare.titolo),
          subtitle: Text(
            '${circolare.autoreNome} ${circolare.autoreCognome} • '
            '${DateFormatter.fromIso(circolare.dataPubblicazione)}',
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go(RouteConstants.docenteCircolari),
        ),
      ),
    );
  }
}
