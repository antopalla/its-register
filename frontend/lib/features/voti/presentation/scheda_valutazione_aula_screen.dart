import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/app_error.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/voti/domain/scheda_valutazione_aula_viewmodel.dart';
import 'package:frontend/shared/models/response/valutazione_aula_preview_response.dart';
import 'package:frontend/shared/widgets/docente_route_scope_error.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata scheda valutazione aula: tabella sola lettura voti + presenze per modulo/edizione.
///
/// Mostra una Table con colonne: Studente, Voto IN_ITINERE, Voto FINALE, Presenze %.
/// Le larghezze delle colonne sono distribuite via LayoutBuilder per evitare scroll
/// orizzontale su Flutter Web. Riga riepilogo in fondo con le medie di classe. Bottone 'Scarica PDF'.
class SchedaValutazioneAulaScreen extends ConsumerWidget {
  const SchedaValutazioneAulaScreen({
    super.key,
    required this.moduloId,
    required this.edizioneId,
  });

  final int moduloId;
  final int edizioneId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final param = (moduloId: moduloId, edizioneId: edizioneId);
    final vmAsync = ref.watch(schedaValutazioneAulaViewModelProvider(param));
    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => _buildContent(context, ref, vm, param),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _buildError(context, ref, e, param),
      ),
    );
  }

  Widget _buildError(
    BuildContext context,
    WidgetRef ref,
    Object error,
    ({int moduloId, int edizioneId}) param,
  ) {
    if (error is AuthError) {
      return DocenteRouteScopeError.outOfScope(
        primaryRoute: RouteConstants.docenteSchedaAula,
        primaryLabel: 'Apri Scheda Aula',
        onRetry: () =>
            ref.invalidate(schedaValutazioneAulaViewModelProvider(param)),
      );
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Errore caricamento scheda: $error'),
          ShadButton(
            onPressed: () =>
                ref.invalidate(schedaValutazioneAulaViewModelProvider(param)),
            child: const Text('Riprova'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    SchedaValutazioneAulaState vm,
    ({int moduloId, int edizioneId}) param,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Scheda Valutazione Aula',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Spacer(),
              _buildDownloadButton(context, ref, vm, param),
            ],
          ),
          const SizedBox(height: 16),
          if (vm.preview == null || vm.preview!.rows.isEmpty)
            const Center(child: Text('Nessun dato disponibile'))
          else
            _buildTable(context, vm.preview!),
        ],
      ),
    );
  }

  Widget _buildDownloadButton(
    BuildContext context,
    WidgetRef ref,
    SchedaValutazioneAulaState vm,
    ({int moduloId, int edizioneId}) param,
  ) {
    if (vm.downloading) {
      return const ShadButton(
        enabled: false,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 8),
            Text('Scarica PDF'),
          ],
        ),
      );
    }
    return ShadButton(
      onPressed: () => ref
          .read(schedaValutazioneAulaViewModelProvider(param).notifier)
          .downloadPdf(),
      child: const Text('Scarica PDF'),
    );
  }

  Widget _buildTable(
    BuildContext context,
    ValutazioneAulaPreviewResponse preview,
  ) {
    final rows = preview.rows;
    final riepilogo = preview.riepilogo;

    // Tabella web-compact: LayoutBuilder distribuisce la larghezza disponibile
    // in modo che tutte e 4 le colonne si adattino senza scorrimento orizzontale.
    // Usa Table con columnWidths derivati da LayoutBuilder per evitare
    // overflow orizzontale su Flutter Web con colonne a numero fisso.
    return LayoutBuilder(
      builder: (context, constraints) {
        // Distribuzione larghezza: Studente 40%, colonne numeriche equamente il restante.
        final totalWidth = constraints.maxWidth;
        final col0Width = totalWidth * 0.40;
        final colNumWidth = (totalWidth * 0.60) / 3;

        final headerStyle = Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold);
        const summaryStyle = TextStyle(fontWeight: FontWeight.bold);
        const cellPadding = EdgeInsets.symmetric(vertical: 10, horizontal: 8);

        Widget cell(String text, {TextStyle? style, bool isHeader = false}) {
          return Container(
            padding: cellPadding,
            alignment: isHeader ? Alignment.centerLeft : Alignment.centerLeft,
            child: Text(text, style: style, overflow: TextOverflow.ellipsis),
          );
        }

        final borderSide = BorderSide(
          color: Theme.of(context).dividerColor,
          width: 0.5,
        );

        TableBorder tableBorder() => TableBorder(
          top: borderSide,
          bottom: borderSide,
          left: borderSide,
          right: borderSide,
          horizontalInside: borderSide,
          verticalInside: borderSide,
        );

        Map<int, TableColumnWidth> columnWidths() => {
          0: FixedColumnWidth(col0Width),
          1: FixedColumnWidth(colNumWidth),
          2: FixedColumnWidth(colNumWidth),
          3: FixedColumnWidth(colNumWidth),
        };

        // Riga intestazione
        final headerRow = TableRow(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          children: [
            cell('Studente', style: headerStyle, isHeader: true),
            cell('Voto IN_ITINERE', style: headerStyle, isHeader: true),
            cell('Voto FINALE', style: headerStyle, isHeader: true),
            cell('Presenze %', style: headerStyle, isHeader: true),
          ],
        );

        // Righe dati
        final dataRows = rows.map((row) {
          return TableRow(
            children: [
              cell('${row.cognome} ${row.nome}'),
              cell(row.votoInItinere?.toStringAsFixed(1) ?? '—'),
              cell(row.votoFinale?.toStringAsFixed(1) ?? '—'),
              cell('${row.percentualePresenze.toStringAsFixed(1)}%'),
            ],
          );
        }).toList();

        // Riga riepilogo
        final summaryRow = TableRow(
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.05),
          ),
          children: [
            cell('Media Classe', style: summaryStyle),
            cell('—', style: summaryStyle),
            cell(
              riepilogo.mediaVotoFinale?.toStringAsFixed(1) ?? '—',
              style: summaryStyle,
            ),
            cell(
              riepilogo.mediaPresenze != null
                  ? '${riepilogo.mediaPresenze!.toStringAsFixed(1)}%'
                  : '—',
              style: summaryStyle,
            ),
          ],
        );

        return Table(
          border: tableBorder(),
          columnWidths: columnWidths(),
          children: [headerRow, ...dataRows, summaryRow],
        );
      },
    );
  }
}
