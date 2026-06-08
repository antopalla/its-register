import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/features/export/domain/export_job_provider.dart';
import 'package:frontend/shared/models/enums/tipo_export.dart';
import 'package:frontend/shared/models/response/export_job_status_response.dart';

/// Card di stato per un singolo tipo di export, legge da [exportAllProvider]
/// usando [tipoExport] come chiave. Polling automatico, ShadBadge colorato con
/// costanti [AppTheme], ShadButton Scarica (DONE) e Riprova (ERROR).
class ExportJobCard extends ConsumerWidget {
  const ExportJobCard({
    super.key,
    required this.tipoExport,
    required this.edizioneId,
    required this.onDownload,
  });

  final TipoExport tipoExport;
  final int edizioneId;

  /// Callback chiamata con il jobId quando l'utente preme "Scarica".
  final Future<void> Function(String jobId) onDownload;

  String get _titolo {
    switch (tipoExport) {
      case TipoExport.presenzeMensili:
        return 'Presenze Mensili';
      case TipoExport.riepilogoDocenti:
        return 'Riepilogo Docenti';
      case TipoExport.calendario:
        return 'Calendario';
    }
  }

  IconData get _icona {
    switch (tipoExport) {
      case TipoExport.presenzeMensili:
        return Icons.people_outlined;
      case TipoExport.riepilogoDocenti:
        return Icons.school_outlined;
      case TipoExport.calendario:
        return Icons.calendar_month_outlined;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allAsync = ref.watch(exportAllProvider);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                _icona,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _titolo,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // AsyncValue esterno: intera mappa provider
          if (allAsync.isLoading && allAsync.valueOrNull == null)
            const LinearProgressIndicator()
          else if (allAsync.hasError && allAsync.valueOrNull == null)
            _buildError(context, ref, allAsync.error.toString())
          else ...[
            // AsyncValue interno: slot per tipo
            Builder(
              builder: (_) {
                final map = allAsync.valueOrNull ?? {};
                final jobAsync =
                    map[tipoExport] ?? const AsyncData<ExportJobStatusResponse?>(null);
                return jobAsync.when(
                  data: (status) => _buildStatus(context, ref, status),
                  loading: () => const LinearProgressIndicator(),
                  error: (e, _) => _buildError(context, ref, e.toString()),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatus(
    BuildContext context,
    WidgetRef ref,
    ExportJobStatusResponse? status,
  ) {
    if (status == null) {
      return const SizedBox.shrink();
    }

    final stato = status.stato;

    switch (stato.toUpperCase()) {
      case 'PENDING':
        return const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShadBadge(
              backgroundColor: AppTheme.badgeWarning,
              child: Text('In attesa...'),
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(),
          ],
        );

      case 'RUNNING':
        return const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShadBadge(
              backgroundColor: AppTheme.badgeWarning,
              child: Text('Elaborazione in corso...'),
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(),
          ],
        );

      case 'DONE':
        return Row(
          children: [
            const ShadBadge(
              backgroundColor: AppTheme.successGreen,
              child: Text('Export completato'),
            ),
            const Spacer(),
            Semantics(
              label: 'Scarica $_titolo',
              button: true,
              child: ShadButton(
                onPressed: () => onDownload(status.jobId),
                leading: const Icon(Icons.download, size: 16),
                child: const Text('Scarica'),
              ),
            ),
          ],
        );

      case 'ERROR':
        return _buildError(
          context,
          ref,
          status.errore ?? 'Errore sconosciuto',
        );

      default:
        return Text('Stato: $stato');
    }
  }

  Widget _buildError(BuildContext context, WidgetRef ref, String messaggio) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.error_outline,
              size: 16,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                messaggio,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 12,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          label: 'Riprova export $_titolo',
          button: true,
          child: ShadButton.outline(
            onPressed: () => ref.invalidate(exportAllProvider),
            leading: const Icon(Icons.refresh, size: 16),
            child: const Text('Riprova'),
          ),
        ),
      ],
    );
  }
}
