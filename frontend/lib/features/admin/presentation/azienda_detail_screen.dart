import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/features/admin/domain/aziende_provider.dart';
import 'package:frontend/features/stage/domain/stage_repository_providers.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/request/stage_request.dart';
import 'package:frontend/shared/models/request/aggiorna_stage_request.dart';
import 'package:frontend/shared/models/response/azienda_detail_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/date_time_picker_field.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata di dettaglio azienda per ROLE_ADMIN.
///
/// Mostra i tutor aziendali associati e gli stage con studenti assegnati.
/// Permette l'aggiunta, modifica e rimozione di stage con validazione Anno 2.
class AziendaDetailScreen extends ConsumerStatefulWidget {
  const AziendaDetailScreen({
    super.key,
    required this.aziendaId,
    required this.ragioneSociale,
  });

  final int aziendaId;
  final String ragioneSociale;

  @override
  ConsumerState<AziendaDetailScreen> createState() =>
      _AziendaDetailScreenState();
}

class _AziendaDetailScreenState extends ConsumerState<AziendaDetailScreen> {
  Future<void> _apriAggiungi() async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (ctx) => ShadSheet(
        title: const Text('Aggiungi Stage'),
        description: const Text('Seleziona uno studente e inserisci le date'),
        child: _AggiungiStageForm(
          aziendaId: widget.aziendaId,
          onSalvato: () {
            Navigator.of(ctx).pop();
            ref.invalidate(aziendaDetailProvider(widget.aziendaId));
          },
        ),
      ),
    );
  }

  Future<void> _apriModifica(StageInfo stage) async {
    await showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (ctx) => ShadSheet(
        title: const Text('Modifica Stage'),
        description: Text(
          '${stage.studenteNome} ${stage.studenteCognome}',
        ),
        child: _ModificaStageForm(
          stage: stage,
          aziendaId: widget.aziendaId,
          onSalvato: () {
            Navigator.of(ctx).pop();
            ref.invalidate(aziendaDetailProvider(widget.aziendaId));
          },
        ),
      ),
    );
  }

  Future<void> _eliminaStage(int stageId) async {
    final conferma = await showDialog<bool>(
      context: context,
      builder: (_) => const ConfirmDialog(
        titolo: 'Elimina stage',
        messaggio: 'Eliminare questo stage? L\'operazione è irreversibile.',
      ),
    );
    if (conferma == true && mounted) {
      try {
        await ref.read(stageRepositoryProvider).elimina(stageId);
        ref.invalidate(aziendaDetailProvider(widget.aziendaId));
      } catch (e) {
        if (mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dettaglioAsync = ref.watch(aziendaDetailProvider(widget.aziendaId));

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(widget.ragioneSociale),
      ),
      body: WebContentArea(
        child: dettaglioAsync.when(
          data: (d) => _buildContent(context, d),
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
                ShadButton.outline(
                  onPressed: () =>
                      ref.invalidate(aziendaDetailProvider(widget.aziendaId)),
                  child: const Text('Riprova'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, AziendaDetailResponse d) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Sezione Tutor Aziendali ──────────────────────────────────
          Text(
            'Tutor Aziendali',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ShadCard(
            child: d.tutorAziendali.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('Nessun tutor aziendale associato'),
                  )
                : Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: d.tutorAziendali
                          .map(
                            (t) => ShadBadge(
                              child: Text('${t.nome} ${t.cognome}'),
                            ),
                          )
                          .toList(),
                    ),
                  ),
          ),
          const SizedBox(height: 32),

          // ── Sezione Stage ────────────────────────────────────────────
          Row(
            children: [
              Expanded(
                child: Text(
                  'Stage',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (d.tutorAziendali.isEmpty)
                const Tooltip(
                  message:
                      'Aggiungere prima un tutor aziendale a questa azienda',
                  child: ShadButton(
                    onPressed: null,
                    child: Text('Aggiungi Stage'),
                  ),
                )
              else
                ShadButton(
                  onPressed: _apriAggiungi,
                  child: const Text('Aggiungi Stage'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          d.stage.isEmpty
              ? const ShadCard(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text('Nessuno stage registrato per questa azienda'),
                  ),
                )
              : Column(
                  children: d.stage
                      .map(
                        (s) => ListTile(
                          leading: CircleAvatar(
                            backgroundColor:
                                _coloreStato(s.stato).withAlpha(30),
                            child: Icon(
                              Icons.work_outline,
                              color: _coloreStato(s.stato),
                            ),
                          ),
                          title: Text(
                            '${s.studenteNome} ${s.studenteCognome}',
                          ),
                          subtitle: Text(
                            '${s.annoCorso != null ? "Anno ${s.annoCorso}° • " : ""}${s.stato} • ${_formatPeriodo(s)}',
                          ),
                          trailing: PopupMenuButton<String>(
                            icon: const Icon(Icons.more_vert),
                            onSelected: (v) {
                              if (v == 'modifica') _apriModifica(s);
                              if (v == 'elimina') _eliminaStage(s.id);
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'modifica',
                                child: Text('Modifica'),
                              ),
                              PopupMenuItem(
                                value: 'elimina',
                                child: Text('Elimina'),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }

  Color _coloreStato(String stato) {
    return switch (stato) {
      'ATTIVO' => Colors.green,
      'COMPLETATO' => Colors.blue,
      'INTERROTTO' => Colors.red,
      _ => Colors.grey,
    };
  }

  String _formatPeriodo(StageInfo s) {
    String fmt(String iso) => DateFormatter.fromIso(iso.substring(0, 10));
    return '${fmt(s.dataInizio)} → ${s.dataFine != null ? fmt(s.dataFine!) : '—'}';
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Form: Aggiungi Stage
// ─────────────────────────────────────────────────────────────────────────────

/// Form per creare un nuovo stage per questa azienda.
///
/// Mostra solo gli studenti di Anno 2 nel selettore.
class _AggiungiStageForm extends ConsumerStatefulWidget {
  const _AggiungiStageForm({
    required this.aziendaId,
    required this.onSalvato,
  });

  final int aziendaId;
  final VoidCallback onSalvato;

  @override
  ConsumerState<_AggiungiStageForm> createState() => _AggiungiStageFormState();
}

class _AggiungiStageFormState extends ConsumerState<_AggiungiStageForm> {
  int? _studenteId;
  int? _tutorAziendaleId;
  DateTime? _dataInizio;
  DateTime? _dataFine;
  final _oreCtrl = TextEditingController();
  bool _loading = false;
  String? _errore;

  @override
  void dispose() {
    _oreCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (_studenteId == null) {
      setState(() => _errore = 'Selezionare uno studente');
      return;
    }
    if (_dataInizio == null) {
      setState(() => _errore = 'La data di inizio è obbligatoria');
      return;
    }
    if (_tutorAziendaleId == null) {
      setState(() => _errore = 'Selezionare un tutor aziendale');
      return;
    }
    setState(() {
      _loading = true;
      _errore = null;
    });
    try {
      await ref.read(stageRepositoryProvider).crea(StageRequest(
            studenteId: _studenteId!,
            aziendaId: widget.aziendaId,
            tutorAziendaleId: _tutorAziendaleId,
            dataInizio: DateFormat('yyyy-MM-dd').format(_dataInizio!),
            dataFine: _dataFine != null
                ? DateFormat('yyyy-MM-dd').format(_dataFine!)
                : null,
            oreTotali: int.tryParse(_oreCtrl.text.trim()),
          ));
      widget.onSalvato();
    } catch (e) {
      setState(() => _errore = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final utentiAsync = ref.watch(utentiProvider);
    final studentiAnno2 = utentiAsync.value
            ?.where((u) => u.ruolo == 'STUDENTE' && u.annoCorso == 2)
            .toList() ??
        [];
    final tutorAziendali = ref
            .watch(aziendaDetailProvider(widget.aziendaId))
            .value
            ?.tutorAziendali ??
        [];

    return Material(
      color: Colors.transparent,
      child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          ShadSelect<int>(
            placeholder: const Text('Studente (Anno 2)'),
            selectedOptionBuilder: (context, value) {
              final u = studentiAnno2.firstWhere(
                (u) => u.id == value,
                orElse: () => studentiAnno2.first,
              );
              return Text('${u.nome} ${u.cognome}');
            },
            onChanged: (v) => setState(() => _studenteId = v),
            options: studentiAnno2
                .map(
                  (u) => ShadOption(
                    value: u.id,
                    child: Text('${u.nome} ${u.cognome}'),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          if (tutorAziendali.isNotEmpty) ...[
            ShadSelect<int>(
              placeholder: const Text('Tutor aziendale *'),
              initialValue: _tutorAziendaleId,
              selectedOptionBuilder: (context, value) {
                final t = tutorAziendali.firstWhere(
                  (t) => t.id == value,
                  orElse: () => tutorAziendali.first,
                );
                return Text('${t.nome} ${t.cognome}');
              },
              onChanged: (v) => setState(() => _tutorAziendaleId = v),
              options: tutorAziendali
                  .map(
                    (t) => ShadOption(
                      value: t.id,
                      child: Text('${t.nome} ${t.cognome}'),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
          ],
          DatePickerField(
            label: 'Data inizio *',
            value: _dataInizio,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            onChanged: (d) => setState(() => _dataInizio = d),
          ),
          const SizedBox(height: 12),
          DatePickerField(
            label: 'Data fine (opzionale)',
            value: _dataFine,
            firstDate: _dataInizio ?? DateTime(2020),
            lastDate: DateTime(2030),
            onChanged: (d) => setState(() => _dataFine = d),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _oreCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Ore totali (opzionale)',
              border: OutlineInputBorder(),
            ),
          ),
          if (_errore != null) ...[
            const SizedBox(height: 12),
            Text(_errore!, style: const TextStyle(color: Colors.red)),
          ],
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading ? null : _salva,
            child: _loading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Salva'),
          ),
        ],
      ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Form: Modifica Stage
// ─────────────────────────────────────────────────────────────────────────────

/// Form per modificare i dati di uno stage esistente.
class _ModificaStageForm extends ConsumerStatefulWidget {
  const _ModificaStageForm({
    required this.stage,
    required this.aziendaId,
    required this.onSalvato,
  });

  final StageInfo stage;
  final int aziendaId;
  final VoidCallback onSalvato;

  @override
  ConsumerState<_ModificaStageForm> createState() => _ModificaStageFormState();
}

class _ModificaStageFormState extends ConsumerState<_ModificaStageForm> {
  DateTime? _dataInizio;
  DateTime? _dataFine;
  int? _tutorAziendaleId;
  late final TextEditingController _oreCtrl;
  bool _loading = false;
  String? _errore;

  @override
  void initState() {
    super.initState();
    _dataInizio =
        DateTime.tryParse(widget.stage.dataInizio.substring(0, 10));
    _dataFine = widget.stage.dataFine != null
        ? DateTime.tryParse(widget.stage.dataFine!.substring(0, 10))
        : null;
    _tutorAziendaleId = widget.stage.tutorAziendaleId;
    _oreCtrl = TextEditingController(
      text: widget.stage.oreTotali?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _oreCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (_dataInizio == null) {
      setState(() => _errore = 'La data di inizio è obbligatoria');
      return;
    }
    if (_tutorAziendaleId == null) {
      setState(() => _errore = 'Selezionare un tutor aziendale');
      return;
    }
    setState(() {
      _loading = true;
      _errore = null;
    });
    try {
      await ref.read(stageRepositoryProvider).aggiorna(
            widget.stage.id,
            AggiornaStageRequest(
              dataInizio: DateFormat('yyyy-MM-dd').format(_dataInizio!),
              dataFine: _dataFine != null
                  ? DateFormat('yyyy-MM-dd').format(_dataFine!)
                  : null,
              oreTotali: int.tryParse(_oreCtrl.text.trim()),
              tutorAziendaleId: _tutorAziendaleId,
            ),
          );
      widget.onSalvato();
    } catch (e) {
      setState(() => _errore = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tutorAziendali = ref
            .watch(aziendaDetailProvider(widget.aziendaId))
            .value
            ?.tutorAziendali ??
        [];

    return Material(
      color: Colors.transparent,
      child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          DatePickerField(
            label: 'Data inizio *',
            value: _dataInizio,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            onChanged: (d) => setState(() => _dataInizio = d),
          ),
          const SizedBox(height: 12),
          DatePickerField(
            label: 'Data fine (opzionale)',
            value: _dataFine,
            firstDate: _dataInizio ?? DateTime(2020),
            lastDate: DateTime(2030),
            onChanged: (d) => setState(() => _dataFine = d),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _oreCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Ore totali (opzionale)',
              border: OutlineInputBorder(),
            ),
          ),
          if (tutorAziendali.isNotEmpty) ...[
            const SizedBox(height: 12),
            ShadSelect<int>(
              placeholder: const Text('Tutor aziendale *'),
              initialValue: _tutorAziendaleId,
              selectedOptionBuilder: (context, value) {
                final t = tutorAziendali.firstWhere(
                  (t) => t.id == value,
                  orElse: () => tutorAziendali.first,
                );
                return Text('${t.nome} ${t.cognome}');
              },
              onChanged: (v) => setState(() => _tutorAziendaleId = v),
              options: tutorAziendali
                  .map(
                    (t) => ShadOption(
                      value: t.id,
                      child: Text('${t.nome} ${t.cognome}'),
                    ),
                  )
                  .toList(),
            ),
          ],
          if (_errore != null) ...[
            const SizedBox(height: 12),
            Text(_errore!, style: const TextStyle(color: Colors.red)),
          ],
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading ? null : _salva,
            child: _loading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Salva modifiche'),
          ),
        ],
      ),
      ),
    );
  }
}
