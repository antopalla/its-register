import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/app_error.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/voti/domain/scheda_valutazione_studente_viewmodel.dart';
import 'package:frontend/shared/models/enums/tipo_voto.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/voto_response.dart';
import 'package:frontend/shared/widgets/docente_route_scope_error.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata scheda valutazione studente per DOCENTE.
///
/// Mostra la lista degli studenti iscritti al modulo/edizione in un ShadTable.
/// Ogni riga ha un bottone 'Valuta' che apre un ShadSheet con il form di inserimento voto
/// e un bottone 'Scarica' che genera il PDF individuale dello studente.
class SchedaValutazioneStudenteScreen extends ConsumerWidget {
  const SchedaValutazioneStudenteScreen({
    super.key,
    required this.moduloId,
    required this.edizioneId,
  });

  final int moduloId;
  final int edizioneId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final param = (moduloId: moduloId, edizioneId: edizioneId);
    final vmAsync = ref.watch(
      schedaValutazioneStudenteViewModelProvider(param),
    );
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
        onRetry: () =>
            ref.invalidate(schedaValutazioneStudenteViewModelProvider(param)),
      );
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Errore caricamento scheda: $error'),
          ShadButton(
            onPressed: () => ref.invalidate(
              schedaValutazioneStudenteViewModelProvider(param),
            ),
            child: const Text('Riprova'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    SchedaValutazioneStudenteState vm,
    ({int moduloId, int edizioneId}) param,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Scheda Valutazione Studenti',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        if (vm.iscrizioni.isEmpty)
          const Center(child: Text('Nessuno studente iscritto'))
        else
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: _buildTable(
                  context,
                  ref,
                  vm,
                  param,
                  constraints.maxWidth,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTable(
    BuildContext context,
    WidgetRef ref,
    SchedaValutazioneStudenteState vm,
    ({int moduloId, int edizioneId}) param,
    double totalWidth,
  ) {
    final headerStyle = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold);
    final borderSide = BorderSide(
      color: Theme.of(context).dividerColor,
      width: 0.5,
    );

    return Table(
      border: TableBorder(
        top: borderSide,
        bottom: borderSide,
        left: borderSide,
        right: borderSide,
        horizontalInside: borderSide,
        verticalInside: borderSide,
      ),
      columnWidths: {
        0: FixedColumnWidth(totalWidth * 0.34),
        1: FixedColumnWidth(totalWidth * 0.19),
        2: FixedColumnWidth(totalWidth * 0.19),
        3: FixedColumnWidth(totalWidth * 0.16),
        4: FixedColumnWidth(totalWidth * 0.12),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          children: [
            _buildHeaderCell('Studente', headerStyle),
            _buildHeaderCell('Voto itin.', headerStyle),
            _buildHeaderCell('Voto finale', headerStyle),
            _buildHeaderCell('Azioni', headerStyle),
            _buildHeaderCell('PDF', headerStyle),
          ],
        ),
        ...vm.iscrizioni.map((iscrizione) {
          final voti = vm.votiPerStudente[iscrizione.studenteId] ?? [];
          final votoInItinere = voti
              .where((v) => v.tipo == 'IN_ITINERE')
              .firstOrNull;
          final votoFinale = voti.where((v) => v.tipo == 'FINALE').firstOrNull;

          return TableRow(
            children: [
              _buildTextCell(
                '${iscrizione.studenteNome} ${iscrizione.studenteCognome}',
              ),
              _buildTextCell(votoInItinere?.valore.toStringAsFixed(1) ?? '—'),
              _buildTextCell(votoFinale?.valore.toStringAsFixed(1) ?? '—'),
              _buildActionCell(
                ShadButton.outline(
                  size: ShadButtonSize.sm,
                  onPressed: () => _apriValutaSheet(
                    context,
                    ref,
                    iscrizione,
                    votoInItinere,
                    votoFinale,
                    param,
                  ),
                  child: const Text('Valuta'),
                ),
              ),
              _buildActionCell(
                _buildDownloadStudenteButton(
                  context,
                  ref,
                  vm,
                  iscrizione,
                  param,
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildHeaderCell(String text, TextStyle? style) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Text(
        text,
        style: style,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildTextCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }

  Widget _buildActionCell(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Align(alignment: Alignment.centerLeft, child: child),
    );
  }

  /// Bottone per il download del PDF individuale di uno studente (colonna PDF).
  Widget _buildDownloadStudenteButton(
    BuildContext context,
    WidgetRef ref,
    SchedaValutazioneStudenteState vm,
    IscrizioneEdizioneResponse iscrizione,
    ({int moduloId, int edizioneId}) param,
  ) {
    final isDownloading = vm.downloadingStudenti.contains(
      iscrizione.studenteId,
    );
    if (isDownloading) {
      return const ShadButton.outline(
        size: ShadButtonSize.sm,
        enabled: false,
        child: SizedBox.square(
          dimension: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    return ShadButton.outline(
      size: ShadButtonSize.sm,
      onPressed: () => ref
          .read(schedaValutazioneStudenteViewModelProvider(param).notifier)
          .downloadStudentePdf(
            studenteId: iscrizione.studenteId,
            nome: iscrizione.studenteNome,
            cognome: iscrizione.studenteCognome,
          ),
      child: const Text('PDF'),
    );
  }

  void _apriValutaSheet(
    BuildContext context,
    WidgetRef ref,
    IscrizioneEdizioneResponse iscrizione,
    VotoResponse? esistenteInItinere,
    VotoResponse? esistenteFinale,
    ({int moduloId, int edizioneId}) param,
  ) {
    final inItinereCtrl = TextEditingController(
      text: esistenteInItinere?.valore.toStringAsFixed(1) ?? '',
    );
    final finaleCtrl = TextEditingController(
      text: esistenteFinale?.valore.toStringAsFixed(1) ?? '',
    );
    final noteCtrl = TextEditingController(
      text: esistenteInItinere?.note ?? esistenteFinale?.note ?? '',
    );

    showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (sheetContext) => ShadSheet(
        title: Text(
          'Valuta ${iscrizione.studenteNome} ${iscrizione.studenteCognome}',
        ),
        description: const Text('Inserisci o aggiorna i voti del modulo.'),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(sheetContext).pop(),
            child: const Text('Annulla'),
          ),
          ShadButton(
            onPressed: () async {
              final notifier = ref.read(
                schedaValutazioneStudenteViewModelProvider(param).notifier,
              );
              final note = noteCtrl.text.trim().isEmpty
                  ? null
                  : noteCtrl.text.trim();
              bool saved = false;
              if (inItinereCtrl.text.trim().isNotEmpty) {
                final v = double.tryParse(inItinereCtrl.text.trim());
                if (v != null) {
                  await notifier.inserisciVoto(
                    studenteId: iscrizione.studenteId,
                    valore: v,
                    tipo: TipoVoto.inItinere,
                    note: note,
                  );
                  saved = true;
                }
              }
              if (finaleCtrl.text.trim().isNotEmpty) {
                final v = double.tryParse(finaleCtrl.text.trim());
                if (v != null) {
                  await notifier.inserisciVoto(
                    studenteId: iscrizione.studenteId,
                    valore: v,
                    tipo: TipoVoto.finale,
                    note: note,
                  );
                  saved = true;
                }
              }
              if (saved && sheetContext.mounted) {
                Navigator.of(sheetContext).pop();
              }
            },
            child: const Text('Salva'),
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Voto IN_ITINERE (0.0–10.0)'),
              const SizedBox(height: 4),
              ShadInput(
                controller: inItinereCtrl,
                placeholder: const Text('es. 7.5'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              const Text('Voto FINALE (0.0–10.0)'),
              const SizedBox(height: 4),
              ShadInput(
                controller: finaleCtrl,
                placeholder: const Text('es. 8.0'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              const Text('Note (opzionale)'),
              const SizedBox(height: 4),
              ShadInput(
                controller: noteCtrl,
                placeholder: const Text('Annotazioni sul rendimento'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
