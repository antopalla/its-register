import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/network/app_error.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/features/stage/domain/stage_repository_providers.dart';
import 'package:frontend/features/stage/domain/tutor_aziendale_viewmodel.dart';
import 'package:frontend/shared/models/request/presenza_stage_request.dart';
import 'package:frontend/shared/models/response/presenza_stage_response.dart';
import 'package:frontend/shared/models/response/stage_detail_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata dettaglio stage per ROLE_TUTOR_AZ.
///
/// Mostra intestazione studente/azienda, metriche (diari da validare, presenza
/// odierna, ultima attività) e azioni rapide (firma presenza, apertura diario).
/// Carica lo storico presenze con stato e orari dalla sezione inferiore.
class DettaglioStageScreen extends ConsumerStatefulWidget {
  const DettaglioStageScreen({super.key, required this.stageId});

  final int stageId;

  @override
  ConsumerState<DettaglioStageScreen> createState() =>
      _DettaglioStageScreenState();
}

class _DettaglioStageScreenState extends ConsumerState<DettaglioStageScreen> {
  @override
  Widget build(BuildContext context) {
    final stageAsync = ref.watch(stageDetailProvider(widget.stageId));
    return Scaffold(
      appBar: AppBar(title: const Text('Dettaglio Stage')),
      body: WebContentArea(
        child: stageAsync.when(
          data: (stage) => _buildContent(context, stage),
          loading: () => const Center(child: CircularProgressIndicator()),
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
    );
  }

  Widget _buildContent(BuildContext context, StageDetailResponse stage) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(stage: stage),
          const SizedBox(height: 16),
          _MetricsRow(stage: stage),
          const SizedBox(height: 20),
          _AzioniCard(
            stage: stage,
            onFirmaPresenzeTap: () => _apriDialogFirma(context, stage),
            onDiarioTap: () =>
                context.push(RouteConstants.tutorAzDiarioStage(widget.stageId)),
          ),
          const SizedBox(height: 20),
          _ContestoCard(stage: stage),
          const SizedBox(height: 20),
          _StoricoPresenzeSection(stageId: widget.stageId),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _apriDialogFirma(
    BuildContext context,
    StageDetailResponse stage,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => _FirmaPresenzaDialog(
        stageId: widget.stageId,
        studenteNomeCompleto:
            '${stage.studenteNome} ${stage.studenteCognome}',
      ),
    );
    if (result == true && mounted) {
      ref.invalidate(stageDetailProvider(widget.stageId));
      ref.invalidate(stagePresenzeProvider(widget.stageId));
      ref.invalidate(stageListProvider);
      ref.invalidate(tutorAziendaleViewModelProvider);
    }
  }
}

// Dialog inline firma presenza

class _FirmaPresenzaDialog extends ConsumerStatefulWidget {
  const _FirmaPresenzaDialog({
    required this.stageId,
    required this.studenteNomeCompleto,
  });

  final int stageId;
  final String studenteNomeCompleto;

  @override
  ConsumerState<_FirmaPresenzaDialog> createState() =>
      _FirmaPresenzaDialogState();
}

class _FirmaPresenzaDialogState extends ConsumerState<_FirmaPresenzaDialog> {
  DateTime _dataSelezionata = DateTime.now();
  bool _presente = true;
  int? _oraIngresso;
  int? _oraUscita;
  final TextEditingController _noteCtrl = TextEditingController();
  bool _invioInCorso = false;
  String? _errore;

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  bool get _firmaAbilitata {
    if (_invioInCorso) return false;
    if (_presente) {
      return _oraIngresso != null &&
          _oraUscita != null &&
          _oraUscita! > _oraIngresso!;
    }
    return true;
  }

  String _toIsoDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}'
      '-${d.month.toString().padLeft(2, '0')}'
      '-${d.day.toString().padLeft(2, '0')}';

  Future<void> _selezionaData() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataSelezionata,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _dataSelezionata = picked);
  }

  Future<void> _eseguiFirma() async {
    setState(() {
      _invioInCorso = true;
      _errore = null;
    });
    try {
      final request = PresenzaStageRequest(
        data: _toIsoDate(_dataSelezionata),
        presente: _presente,
        orarioIngresso: _presente && _oraIngresso != null
            ? TimeOfDay(hour: _oraIngresso!, minute: 0)
            : null,
        orarioUscita: _presente && _oraUscita != null
            ? TimeOfDay(hour: _oraUscita!, minute: 0)
            : null,
        note: _noteCtrl.text.isEmpty ? null : _noteCtrl.text,
      );
      await ref
          .read(stageRepositoryProvider)
          .registraPresenza(widget.stageId, request);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      setState(() {
        _invioInCorso = false;
        _errore = _descriviErrore(e);
      });
    }
  }

  String _descriviErrore(Object e) {
    if (e is ValidationError) {
      return e.message ?? e.fields?.values.join(', ') ?? 'Validazione fallita';
    }
    if (e is NetworkError) return 'Errore di rete. Verifica connessione.';
    if (e is ServerError) return 'Errore server (${e.statusCode})';
    return 'Errore durante la firma.';
  }

  @override
  Widget build(BuildContext context) {
    final dataFmt = DateFormatter.format(_dataSelezionata);
    // AlertDialog usa IntrinsicWidth internamente, causando problemi a ShadSelect (LayoutBuilder).
    // Usare Dialog con SizedBox esplicita per evitare le query sulle dimensioni intrinseche.
    return Dialog(
      child: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Titolo
              Text(
                'Firma presenza',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(
                widget.studenteNomeCompleto,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Divider(height: 24),

              // Data
              const Text('Data', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              ShadButton.outline(
                onPressed: _selezionaData,
                child: Text(dataFmt),
              ),
              const SizedBox(height: 16),

              // Interruttore presenza
              Row(
                children: [
                  const Text('Presente'),
                  const SizedBox(width: 12),
                  ShadSwitch(
                    value: _presente,
                    onChanged: (v) => setState(() {
                      _presente = v;
                      if (!v) {
                        _oraIngresso = null;
                        _oraUscita = null;
                      }
                    }),
                  ),
                ],
              ),

              if (_presente) ...[
                const SizedBox(height: 16),
                const Text(
                  'Ora ingresso',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                ShadSelect<int>(
                  placeholder: const Text('Seleziona ora'),
                  selectedOptionBuilder: (context, v) => Text('$v:00'),
                  onChanged: (v) => setState(() {
                    _oraIngresso = v;
                    if (_oraUscita != null && _oraUscita! <= (v ?? 0)) {
                      _oraUscita = null;
                    }
                  }),
                  options: List.generate(15, (i) => i + 7)
                      .map((h) => ShadOption(value: h, child: Text('$h:00')))
                      .toList(),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ora uscita',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                ShadSelect<int>(
                  placeholder: const Text('Seleziona ora'),
                  selectedOptionBuilder: (context, v) => Text('$v:00'),
                  onChanged: (v) => setState(() => _oraUscita = v),
                  options: List.generate(15, (i) => i + 7)
                      .where((h) => h > (_oraIngresso ?? 6))
                      .map((h) => ShadOption(value: h, child: Text('$h:00')))
                      .toList(),
                ),
              ],

              const SizedBox(height: 12),
              const Text(
                'Note (opzionale)',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              ShadInput(
                controller: _noteCtrl,
                placeholder: const Text('Note opzionali'),
                maxLines: 2,
              ),

              if (_errore != null) ...[
                const SizedBox(height: 8),
                Text(
                  _errore!,
                  style: const TextStyle(color: Colors.red),
                ),
              ],

              const SizedBox(height: 24),
              // Azioni
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Annulla'),
                  ),
                  const SizedBox(width: 8),
                  ShadButton(
                    enabled: _firmaAbilitata,
                    onPressed: _eseguiFirma,
                    child: _invioInCorso
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Firma'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Sezione storico presenze

class _StoricoPresenzeSection extends ConsumerWidget {
  const _StoricoPresenzeSection({required this.stageId});

  final int stageId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final presenzeAsync = ref.watch(stagePresenzeProvider(stageId));
    return ShadCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Storico presenze',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          presenzeAsync.when(
            data: (presenze) {
              if (presenze.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text('Nessuna presenza registrata.'),
                );
              }
              return Column(
                children:
                    presenze.map((p) => _PresenzaRow(presenza: p)).toList(),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(
              AppSnackbar.messageFor(e),
              style: TextStyle(
                  color: Theme.of(context).colorScheme.error, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _PresenzaRow extends StatelessWidget {
  const _PresenzaRow({required this.presenza});

  final PresenzaStageResponse presenza;

  @override
  Widget build(BuildContext context) {
    // data è stringa YYYY-MM-DD dal backend
    final parts = presenza.data.split('-');
    final dataDisplay = parts.length == 3
        ? '${parts[2]}/${parts[1]}/${parts[0]}'
        : presenza.data;

    String oreDisplay = '';
    if (presenza.presente &&
        presenza.orarioIngresso != null &&
        presenza.orarioUscita != null) {
      final ing = presenza.orarioIngresso!;
      final usc = presenza.orarioUscita!;
      oreDisplay =
          '${ing.hour.toString().padLeft(2, '0')}:${ing.minute.toString().padLeft(2, '0')}'
          ' – ${usc.hour.toString().padLeft(2, '0')}:${usc.minute.toString().padLeft(2, '0')}';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              dataDisplay,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(width: 8),
          ShadBadge(
            backgroundColor: presenza.presente
                ? Colors.green.shade600
                : Colors.red.shade400,
            child: Text(
              presenza.presente ? 'Presente' : 'Assente',
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ),
          if (oreDisplay.isNotEmpty) ...[
            const SizedBox(width: 10),
            Text(
              oreDisplay,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (presenza.note != null && presenza.note!.isNotEmpty) ...[
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                presenza.note!,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontStyle: FontStyle.italic),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Sub-widgets per il layout principale

class _Header extends StatelessWidget {
  const _Header({required this.stage});

  final StageDetailResponse stage;

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${stage.studenteNome} ${stage.studenteCognome}',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            stage.aziendaNome,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ShadBadge(child: Text(stage.stato)),
              if (stage.oreTotali != null)
                ShadBadge(
                  backgroundColor: Colors.green.shade600,
                  child: Text(
                    'Ore previste ${stage.oreTotali}',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricsRow extends StatelessWidget {
  const _MetricsRow({required this.stage});

  final StageDetailResponse stage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MetricCard(
            label: 'Diari da validare',
            value: '${stage.diariDaValidare}',
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            label: stage.presenzeDaFirmare == 0
                ? 'Presenza odierna'
                : 'Da firmare oggi',
            value: stage.presenzeDaFirmare == 0 ? '✓' : '1',
            color:
                stage.presenzeDaFirmare == 0 ? Colors.green : Colors.orange,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            label: 'Ultima attività',
            value: _formatData(stage.ultimaAttivita) ?? 'Nessuna',
            color: Colors.teal,
          ),
        ),
      ],
    );
  }

  String? _formatData(String? iso) =>
      iso == null ? null : DateFormatter.fromIso(iso);
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _AzioniCard extends StatelessWidget {
  const _AzioniCard({
    required this.stage,
    required this.onFirmaPresenzeTap,
    required this.onDiarioTap,
  });

  final StageDetailResponse stage;
  final VoidCallback onFirmaPresenzeTap;
  final VoidCallback onDiarioTap;

  @override
  Widget build(BuildContext context) {
    final oggiGiaFirmata = stage.presenzeDaFirmare == 0;
    return ShadCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Azioni',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ShadButton(
                  key: const ValueKey('stage_firma_presenze_btn'),
                  onPressed: onFirmaPresenzeTap,
                  leading: Icon(
                    oggiGiaFirmata
                        ? Icons.check_circle
                        : Icons.assignment_turned_in,
                  ),
                  child: Text(
                    oggiGiaFirmata
                        ? 'Aggiorna presenza'
                        : 'Firma presenza oggi',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ShadButton.outline(
                  key: const ValueKey('stage_diario_btn'),
                  onPressed: onDiarioTap,
                  leading: const Icon(Icons.menu_book_outlined),
                  child: const Text('Apri diario'),
                ),
              ),
            ],
          ),
          if (oggiGiaFirmata) ...[
            const SizedBox(height: 8),
            Text(
              'Presenza odierna già registrata. Premi "Aggiorna" per modificarla.',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.green.shade700),
            ),
          ],
        ],
      ),
    );
  }
}

class _ContestoCard extends StatelessWidget {
  const _ContestoCard({required this.stage});

  final StageDetailResponse stage;

  String? _formatData(String? iso) =>
      iso == null ? null : DateFormatter.fromIso(iso);

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contesto stage',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          _DetailRow(
            label: 'Studente',
            value: '${stage.studenteNome} ${stage.studenteCognome}',
          ),
          _DetailRow(label: 'Azienda', value: stage.aziendaNome),
          _DetailRow(
            label: 'Periodo',
            value:
                '${_formatData(stage.dataInizio) ?? stage.dataInizio}'
                '${stage.dataFine != null ? ' – ${_formatData(stage.dataFine)!}' : ''}',
          ),
          _DetailRow(label: 'Stato', value: stage.stato),
          if (stage.tutorAziendaleNome != null)
            _DetailRow(
              label: 'Tutor aziendale',
              value: stage.tutorAziendaleNome!,
            ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
