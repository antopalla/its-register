import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:collection/collection.dart';
import 'package:frontend/core/network/app_error.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/admin/domain/edizione_detail_provider.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/moduli_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/request/aggiorna_ore_request.dart';
import 'package:frontend/shared/models/request/docente_modulo_request.dart';
import 'package:frontend/shared/models/request/iscrizione_request.dart';
import 'package:frontend/shared/models/response/docente_con_totale_ore_response.dart';
import 'package:frontend/shared/models/response/docente_modulo_response.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

// ============================================================
// Schermata atterraggio: Dettaglio Edizione
// ============================================================

/// Schermata di dettaglio edizione: tre card per navigare alle sottoschermate.
///
/// - Panoramica: assegnazioni docente-modulo con modifica ore
/// - Studenti:   iscritti con enroll/unenroll
/// - Docenti:    elenco docenti con totale ore
class EdizioneDetailScreen extends ConsumerWidget {
  const EdizioneDetailScreen({
    super.key,
    required this.edizioneId,
    required this.edizioneName,
  });

  final int edizioneId;
  final String edizioneName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(edizioneName),
      ),
      body: WebContentArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Sezioni', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.assignment_outlined,
                title: 'Panoramica',
                subtitle:
                    'Assegnazioni docente-modulo e modifica ore assegnate',
                onTap: () {
                  final uri = Uri(
                    path: RouteConstants.adminEdizionePanoramica(edizioneId),
                    queryParameters: {'nome': edizioneName},
                  );
                  context.push(uri.toString());
                },
              ),
              const SizedBox(height: 12),
              _SectionCard(
                icon: Icons.people_outlined,
                title: 'Studenti',
                subtitle:
                    'Elenco studenti iscritti — iscrivi o disiscrivi studenti',
                onTap: () {
                  final uri = Uri(
                    path: RouteConstants.adminEdizioneStudenti(edizioneId),
                    queryParameters: {'nome': edizioneName},
                  );
                  context.push(uri.toString());
                },
              ),
              const SizedBox(height: 12),
              _SectionCard(
                icon: Icons.school_outlined,
                title: 'Docenti',
                subtitle: 'Elenco docenti assegnati con totale ore',
                onTap: () {
                  final uri = Uri(
                    path: RouteConstants.adminEdizioneDocenti(edizioneId),
                    queryParameters: {'nome': edizioneName},
                  );
                  context.push(uri.toString());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card cliccabile per navigare a una sezione dell'edizione.
class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                icon,
                size: 32,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// Schermata Panoramica
// ============================================================

/// Schermata Panoramica: assegnazioni docente-modulo con modifica ore.
class EdizionePanoramicaScreen extends ConsumerWidget {
  const EdizionePanoramicaScreen({
    super.key,
    required this.edizioneId,
    required this.edizioneName,
  });

  final int edizioneId;
  final String edizioneName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assignmentsAsync = ref.watch(edizioneAssignmentsProvider(edizioneId));

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text('$edizioneName — Panoramica'),
      ),
      body: WebContentArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ShadButton(
                    onPressed: () =>
                        _mostraAssegnaDocenteDialog(context, ref, edizioneId),
                    leading: const Icon(
                      Icons.person_add_alt_outlined,
                      size: 16,
                    ),
                    child: const Text('Assegna Docente/Modulo'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: assignmentsAsync.when(
                data: (assignments) {
                  if (assignments.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nessuna assegnazione docente-modulo per questa edizione',
                      ),
                    );
                  }
                  return ShadTable(
                    columnCount: 4,
                    rowCount: assignments.length,
                    pinnedRowCount: 1,
                    columnSpanExtent: (index) => switch (index) {
                      0 => const FractionalTableSpanExtent(0.35), // Docente
                      1 => const FractionalTableSpanExtent(0.35), // Modulo
                      2 => const FractionalTableSpanExtent(0.20), // Ore
                      _ => const FractionalTableSpanExtent(0.10), // actions
                    },
                    header: (context, col) => ShadTableCell.header(
                      child: Text(
                        ['Docente', 'Modulo', 'Ore Assegnate', ''][col],
                      ),
                    ),
                    builder: (context, vicinity) {
                      final assignment = assignments[vicinity.row];
                      return ShadTableCell(
                        child: switch (vicinity.column) {
                          0 => Text(
                            '${assignment.docenteNome} ${assignment.docenteCognome}',
                            overflow: TextOverflow.ellipsis,
                          ),
                          1 => Text(
                            assignment.moduloNome,
                            overflow: TextOverflow.ellipsis,
                          ),
                          2 => Text('${assignment.oreAssegnate}'),
                          3 => Center(
                            child: PopupMenuButton<String>(
                              icon: const Icon(Icons.more_vert, size: 18),
                              padding: EdgeInsets.zero,
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'modifica',
                                  child: ListTile(
                                    leading: Icon(Icons.edit_outlined),
                                    title: Text('Modifica ore'),
                                    dense: true,
                                  ),
                                ),
                              ],
                              onSelected: (v) {
                                if (v == 'modifica') {
                                  _mostraModificaOreSheet(
                                    context,
                                    ref,
                                    edizioneId,
                                    assignment,
                                  );
                                }
                              },
                            ),
                          ),
                          _ => const SizedBox.shrink(),
                        },
                      );
                    },
                  );
                },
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
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ShadButton(
                        onPressed: () => ref.invalidate(
                          edizioneAssignmentsProvider(edizioneId),
                        ),
                        child: const Text('Riprova'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Apre il ShadSheet per modificare le ore assegnate a un'assegnazione.
///
/// Il [ref] viene catturato prima dell'await per evitare l'uso di un ref
/// appartenente a un widget già smontato dopo la chiusura del sheet.
Future<void> _mostraModificaOreSheet(
  BuildContext context,
  WidgetRef ref,
  int edizioneId,
  DocenteModuloResponse assignment,
) async {
  // Cattura il notifier PRIMA dell'await: il ref potrebbe diventare
  // non valido dopo la chiusura del sheet se il widget viene smontato.
  final notifier = ref.read(edizioneAssignmentsProvider(edizioneId).notifier);

  await showShadSheet<void>(
    context: context,
    side: ShadSheetSide.right,
    builder: (sheetContext) =>
        _ModificaOreSheet(notifier: notifier, assignment: assignment),
  );
  // Non chiamare ref.invalidate() qui: il notifier già chiama invalidateSelf()
  // internamente dopo il salvataggio. Chiamarlo qui causa l'errore
  // "ref usato dopo lo smontaggio del widget".
}

/// Apre il dialog di assegnazione docente/modulo e aggiorna le assegnazioni
/// dopo la chiusura.
Future<void> _mostraAssegnaDocenteDialog(
  BuildContext context,
  WidgetRef ref,
  int edizioneId,
) async {
  await showDialog<void>(
    context: context,
    builder: (_) => _AssegnaDocenteModuloDialog(edizioneId: edizioneId),
  );
  // Aggiorna sempre la lista dopo la chiusura del dialog (anche su Annulla
  // è un refetch innocuo). Chiamato qui anziché nel dialog per evitare
  // ref-after-dispose se il Panoramica screen viene smontato.
  ref.invalidate(edizioneAssignmentsProvider(edizioneId));
}

// ============================================================
// Sheet modifica ore
// ============================================================

/// Sheet di modifica ore assegnate per un'assegnazione docente-modulo.
///
/// Riceve il [notifier] come parametro esplicito invece di accedervi tramite ref
/// per evitare l'errore "ref usato dopo lo smontaggio del widget" quando
/// il sheet viene chiuso e il widget genitore viene smontato.
class _ModificaOreSheet extends ConsumerStatefulWidget {
  const _ModificaOreSheet({required this.notifier, required this.assignment});

  final EdizioneAssignmentsNotifier notifier;
  final DocenteModuloResponse assignment;

  @override
  ConsumerState<_ModificaOreSheet> createState() => _ModificaOreSheetState();
}

class _ModificaOreSheetState extends ConsumerState<_ModificaOreSheet> {
  late final TextEditingController _oreCtrl;
  String? _errorMessage;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _oreCtrl = TextEditingController(
      text: widget.assignment.oreAssegnate.toString(),
    );
  }

  @override
  void dispose() {
    _oreCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    final ore = int.tryParse(_oreCtrl.text.trim());
    if (ore == null || ore < 1) {
      setState(() => _errorMessage = 'Inserisci un valore valido (minimo 1)');
      return;
    }
    if (ore > widget.assignment.moduloOreTotali) {
      setState(() => _errorMessage =
          'Le ore assegnate non possono superare le ore totali del modulo (${widget.assignment.moduloOreTotali} h)');
      return;
    }
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      await widget.notifier.aggiorna(
        widget.assignment.id,
        AggiornaOreRequest(oreAssegnate: ore),
      );
      if (mounted) {
        Navigator.of(context).pop();
        AppSnackbar.showSuccess(context, 'Ore aggiornate con successo');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _errorMessage = 'Errore durante il salvataggio');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ShadSheet(
      title: const Text('Modifica ore assegnate'),
      // Material è necessario per TextFormField: ShadSheet non lo fornisce.
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Docente: ${widget.assignment.docenteNome} ${widget.assignment.docenteCognome}',
              ),
              const SizedBox(height: 4),
              Text('Modulo: ${widget.assignment.moduloNome}'),
              const SizedBox(height: 4),
              Text('Ore totali modulo: ${widget.assignment.moduloOreTotali} h'),
              const SizedBox(height: 16),
              const Text('Ore assegnate'),
              const SizedBox(height: 4),
              TextFormField(
                controller: _oreCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Es. 40',
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 4),
                Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ],
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ShadButton.outline(
                    onPressed: _loading
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Annulla'),
                  ),
                  const SizedBox(width: 8),
                  ShadButton(
                    onPressed: _loading ? null : _salva,
                    child: _loading
                        ? const SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Salva'),
                  ),
                ],
              ),
            ],
          ),
        ), // Material
      ),
    );
  }
}

// ============================================================
// Schermata Studenti
// ============================================================

/// Schermata Studenti: iscrizioni attive con enroll/unenroll.
class EdizioneStudentiScreen extends ConsumerWidget {
  const EdizioneStudentiScreen({
    super.key,
    required this.edizioneId,
    required this.edizioneName,
  });

  final int edizioneId;
  final String edizioneName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentiAsync = ref.watch(edizioneStudentiProvider(edizioneId));

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text('$edizioneName — Studenti'),
      ),
      body: WebContentArea(
        child: Column(
          children: [
            // Intestazione con pulsante iscrizione
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ShadButton(
                    onPressed: () =>
                        _mostraIscrizioneSheet(context, ref, edizioneId),
                    leading: const Icon(Icons.person_add_outlined, size: 16),
                    child: const Text('Iscrivi Studente'),
                  ),
                ],
              ),
            ),
            // Tabella
            Expanded(
              child: studentiAsync.when(
                data: (iscrizioni) {
                  if (iscrizioni.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nessuno studente iscritto a questa edizione',
                      ),
                    );
                  }
                  return ShadTable(
                    columnCount: 5,
                    rowCount: iscrizioni.length,
                    pinnedRowCount: 1,
                    columnSpanExtent: (index) => switch (index) {
                      0 => const FractionalTableSpanExtent(0.22), // Nome
                      1 => const FractionalTableSpanExtent(0.22), // Cognome
                      2 => const FractionalTableSpanExtent(0.26), // Data Iscr.
                      3 => const FractionalTableSpanExtent(0.20), // Stato
                      _ => const FractionalTableSpanExtent(0.10), // actions
                    },
                    header: (context, col) => ShadTableCell.header(
                      child: Text(
                        [
                          'Nome',
                          'Cognome',
                          'Data Iscrizione',
                          'Stato',
                          '',
                        ][col],
                      ),
                    ),
                    builder: (context, vicinity) {
                      final IscrizioneEdizioneResponse isc =
                          iscrizioni[vicinity.row];
                      return ShadTableCell(
                        child: switch (vicinity.column) {
                          0 => Text(
                            isc.studenteNome,
                            overflow: TextOverflow.ellipsis,
                          ),
                          1 => Text(
                            isc.studenteCognome,
                            overflow: TextOverflow.ellipsis,
                          ),
                          2 => Text(
                            isc.dataIscrizione,
                            overflow: TextOverflow.ellipsis,
                          ),
                          3 => Text(isc.stato, overflow: TextOverflow.ellipsis),
                          4 => Center(
                            child: PopupMenuButton<String>(
                              icon: const Icon(Icons.more_vert, size: 18),
                              padding: EdgeInsets.zero,
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'disiscrivi',
                                  child: ListTile(
                                    leading: Icon(Icons.person_remove_outlined),
                                    title: Text('Disiscrivi'),
                                    dense: true,
                                  ),
                                ),
                              ],
                              onSelected: (v) {
                                if (v == 'disiscrivi') {
                                  _confermaDisiscrizioneDialog(
                                    context,
                                    ref,
                                    edizioneId,
                                    isc,
                                  );
                                }
                              },
                            ),
                          ),
                          _ => const SizedBox.shrink(),
                        },
                      );
                    },
                  );
                },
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
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ShadButton(
                        onPressed: () => ref.invalidate(
                          edizioneStudentiProvider(edizioneId),
                        ),
                        child: const Text('Riprova'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mostra un dialog di conferma prima di disiscrivere lo studente.
Future<void> _confermaDisiscrizioneDialog(
  BuildContext context,
  WidgetRef ref,
  int edizioneId,
  IscrizioneEdizioneResponse iscrizione,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Conferma disiscrizione'),
      content: Text(
        'Vuoi disiscrivere ${iscrizione.studenteNome} ${iscrizione.studenteCognome} da questa edizione?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Annulla'),
        ),
        ShadButton.destructive(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Disiscrivi'),
        ),
      ],
    ),
  );
  if (confirmed == true) {
    try {
      await ref
          .read(edizioneStudentiProvider(edizioneId).notifier)
          .disiscrivi(iscrizione.id);
      if (context.mounted) {
        AppSnackbar.showSuccess(context, 'Studente disiscritto con successo');
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackbar.showError(context, e);
      }
    }
  }
}

/// Apre il ShadSheet per selezionare e iscrivere uno studente all'edizione.
Future<void> _mostraIscrizioneSheet(
  BuildContext context,
  WidgetRef ref,
  int edizioneId,
) async {
  // Cattura il notifier prima dell'await per evitare ref-after-dispose.
  final notifier = ref.read(edizioneStudentiProvider(edizioneId).notifier);

  await showShadSheet<void>(
    context: context,
    side: ShadSheetSide.right,
    builder: (sheetContext) =>
        _IscrizioneStudenteSheet(edizioneId: edizioneId, notifier: notifier),
  );
  // Non chiamare ref.invalidate() qui: il notifier chiama invalidateSelf()
  // internamente dopo ogni operazione.
}

// ============================================================
// Sheet iscrizione studente
// ============================================================

/// Sheet per iscrivere uno studente all'edizione.
class _IscrizioneStudenteSheet extends ConsumerStatefulWidget {
  const _IscrizioneStudenteSheet({
    required this.edizioneId,
    required this.notifier,
  });

  final int edizioneId;
  final EdizioneStudentiNotifier notifier;

  @override
  ConsumerState<_IscrizioneStudenteSheet> createState() =>
      _IscrizioneStudenteSheetState();
}

class _IscrizioneStudenteSheetState
    extends ConsumerState<_IscrizioneStudenteSheet> {
  int? _selectedStudenteId;
  bool _loading = false;
  String? _errorMessage;

  /// Esegue l'iscrizione dello studente selezionato all'edizione.
  Future<void> _iscrivi() async {
    if (_selectedStudenteId == null) {
      setState(() => _errorMessage = 'Seleziona uno studente');
      return;
    }
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      await widget.notifier.iscriviStudente(
        IscrizioneRequest(studenteId: _selectedStudenteId!),
      );
      if (mounted) {
        Navigator.of(context).pop();
        AppSnackbar.showSuccess(context, 'Studente iscritto con successo');
      }
    } catch (e) {
      if (mounted) {
        setState(
          () => _errorMessage = e is StateConflictError
              ? "Lo studente è già iscritto attivamente a un'edizione"
              : AppSnackbar.messageFor(e),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final utentiAsync = ref.watch(utentiProvider);
    final iscrittiAsync = ref.watch(
      edizioneStudentiProvider(widget.edizioneId),
    );

    return ShadSheet(
      title: const Text('Iscrivi studente'),
      // Material è necessario per DropdownButtonFormField: ShadSheet non lo fornisce.
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Seleziona uno studente da iscrivere a questa edizione:',
              ),
              const SizedBox(height: 12),
              // Selezione studente: mostra solo ruolo STUDENTE, attivi, non già iscritti
              utentiAsync.when(
                data: (utenti) {
                  final iscrittiIds =
                      iscrittiAsync.valueOrNull
                          ?.map((i) => i.studenteId)
                          .toSet() ??
                      <int>{};
                  final disponibili = utenti
                      .where(
                        (u) =>
                            u.ruolo == 'STUDENTE' &&
                            u.attivo &&
                            !iscrittiIds.contains(u.id),
                      )
                      .toList();
                  if (disponibili.isEmpty) {
                    return const Text(
                      "Nessuno studente disponibile per l'iscrizione.",
                      style: TextStyle(color: Colors.orange),
                    );
                  }
                  return DropdownButtonFormField<int>(
                    decoration: const InputDecoration(
                      labelText: 'Studente',
                      border: OutlineInputBorder(),
                    ),
                    initialValue: _selectedStudenteId,
                    items: disponibili
                        .map(
                          (u) => DropdownMenuItem(
                            value: u.id,
                            child: Text('${u.cognome} ${u.nome}'),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _selectedStudenteId = v),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text(
                  AppSnackbar.messageFor(e),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 8),
                Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ],
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ShadButton.outline(
                    onPressed: _loading
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Annulla'),
                  ),
                  const SizedBox(width: 8),
                  ShadButton(
                    onPressed: _loading ? null : _iscrivi,
                    child: _loading
                        ? const SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Iscrivi'),
                  ),
                ],
              ),
            ],
          ),
        ), // Material
      ),
    );
  }
}

// ============================================================
// Schermata Docenti
// ============================================================

/// Schermata Docenti: elenco docenti con totale ore assegnate (sola lettura).
class EdizioneDocentiScreen extends ConsumerWidget {
  const EdizioneDocentiScreen({
    super.key,
    required this.edizioneId,
    required this.edizioneName,
  });

  final int edizioneId;
  final String edizioneName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docentiAsync = ref.watch(edizioneDocentiProvider(edizioneId));

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text('$edizioneName — Docenti'),
      ),
      body: WebContentArea(
        child: docentiAsync.when(
          data: (docenti) {
            if (docenti.isEmpty) {
              return const Center(
                child: Text('Nessun docente assegnato a questa edizione'),
              );
            }
            return ShadTable(
              columnCount: 4,
              rowCount: docenti.length,
              pinnedRowCount: 1,
              columnSpanExtent: (index) => switch (index) {
                0 => const FractionalTableSpanExtent(0.25), // Nome
                1 => const FractionalTableSpanExtent(0.25), // Cognome
                2 => const FractionalTableSpanExtent(0.38), // Email
                _ => const FractionalTableSpanExtent(0.12), // Totale Ore
              },
              header: (context, col) => ShadTableCell.header(
                child: Text(['Nome', 'Cognome', 'Email', 'Totale Ore'][col]),
              ),
              builder: (context, vicinity) {
                final DocenteConTotaleOreResponse d = docenti[vicinity.row];
                return ShadTableCell(
                  child: switch (vicinity.column) {
                    0 => Text(d.nome, overflow: TextOverflow.ellipsis),
                    1 => Text(d.cognome, overflow: TextOverflow.ellipsis),
                    2 => Text(d.email, overflow: TextOverflow.ellipsis),
                    3 => Text('${d.totaleOre}'),
                    _ => const SizedBox.shrink(),
                  },
                );
              },
            );
          },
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
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ShadButton(
                  onPressed: () =>
                      ref.invalidate(edizioneDocentiProvider(edizioneId)),
                  child: const Text('Riprova'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// Dialog assegna docente/modulo
// ============================================================

/// Dialog per assegnare un docente + modulo a un'edizione.
class _AssegnaDocenteModuloDialog extends ConsumerStatefulWidget {
  const _AssegnaDocenteModuloDialog({required this.edizioneId});
  final int edizioneId;

  @override
  ConsumerState<_AssegnaDocenteModuloDialog> createState() =>
      _AssegnaDocenteModuloDialogState();
}

class _AssegnaDocenteModuloDialogState
    extends ConsumerState<_AssegnaDocenteModuloDialog> {
  int? _docenteId;
  int? _moduloId;
  final _oreCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _oreCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final utentiAsync = ref.watch(utentiProvider);
    final moduliAsync = ref.watch(moduliProvider);

    return AlertDialog(
      title: const Text('Assegna Docente / Modulo'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            utentiAsync.when(
              data: (utenti) {
                final docenti = utenti
                    .where((u) => u.ruolo == 'DOCENTE' && u.attivo)
                    .toList();
                return DropdownButtonFormField<int>(
                  key: const ValueKey('assegna_docente_dropdown'),
                  decoration: const InputDecoration(
                    labelText: 'Docente *',
                    border: OutlineInputBorder(),
                  ),
                  initialValue: _docenteId,
                  items: docenti
                      .map(
                        (u) => DropdownMenuItem(
                          value: u.id,
                          child: Text('${u.nome} ${u.cognome}'),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _docenteId = v),
                );
              },
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(
                AppSnackbar.messageFor(e),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 12),
            moduliAsync.when(
              data: (moduli) => DropdownButtonFormField<int>(
                key: const ValueKey('assegna_modulo_dropdown'),
                decoration: const InputDecoration(
                  labelText: 'Modulo *',
                  border: OutlineInputBorder(),
                ),
                initialValue: _moduloId,
                items: moduli
                    .map(
                      (m) => DropdownMenuItem(
                        value: m.id,
                        child: Text('${m.nome} (ID: ${m.id})'),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _moduloId = v),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(
                AppSnackbar.messageFor(e),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('assegna_ore_field'),
              controller: _oreCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Ore assegnate *',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annulla'),
        ),
        ElevatedButton(
          onPressed: (_loading || _docenteId == null || _moduloId == null)
              ? null
              : () async {
                  final ore = int.tryParse(_oreCtrl.text.trim());
                  if (ore == null || ore <= 0) {
                    AppSnackbar.showWarning(context, 'Inserisci ore valide');
                    return;
                  }
                  final moduli = ref.read(moduliProvider).valueOrNull ?? [];
                  final selectedModulo =
                      moduli.firstWhereOrNull((m) => m.id == _moduloId);
                  if (selectedModulo != null &&
                      ore > selectedModulo.oreTotali) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Le ore assegnate non possono superare le ore totali del modulo (${selectedModulo.oreTotali} h)',
                        ),
                      ),
                    );
                    return;
                  }
                  setState(() => _loading = true);
                  try {
                    await ref
                        .read(edizioniProvider.notifier)
                        .aggiungiDocenteModulo(
                          widget.edizioneId,
                          DocenteModuloRequest(
                            docenteId: _docenteId!,
                            moduloId: _moduloId!,
                            oreAssegnate: ore,
                          ),
                        );
                    if (context.mounted) {
                      Navigator.of(context).pop();
                      AppSnackbar.showSuccess(
                        context,
                        'Docente/modulo assegnato',
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      AppSnackbar.showError(context, e);
                    }
                  } finally {
                    if (mounted) setState(() => _loading = false);
                  }
                },
          child: _loading
              ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Assegna'),
        ),
      ],
    );
  }
}
