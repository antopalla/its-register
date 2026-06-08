import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/export/domain/export_job_provider.dart';
import 'package:frontend/shared/models/enums/tipo_export.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/export_job_card.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata export report per ROLE_ADMIN.
///
/// Selezione edizione, mese e anno con ShadSelect. Il pulsante "Genera tutti"
/// avvia i 3 job in parallelo tramite [ExportAllNotifier.avviaAll()].
/// Ogni [ExportJobCard] mostra lo stato indipendente del proprio tipo.
class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  int? _edizioneId;
  bool _triggered = false;
  int _mese = DateTime.now().month;
  int _anno = DateTime.now().year;

  @override
  Widget build(BuildContext context) {
    final edizioniAsync = ref.watch(edizioniProvider);

    return WebContentArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ShadCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Genera Export',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Seleziona edizione, mese e anno per generare tutti e 3 i report.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  // Selettore edizione
                  edizioniAsync.when(
                    data: (edizioni) => ShadSelect<int>(
                      placeholder: const Text('Edizione *'),
                      selectedOptionBuilder: (context, value) {
                        final ed = edizioni.firstWhere(
                          (e) => e.id == value,
                          orElse: () => EdizioneResponse(
                            id: value,
                            nome: '$value',
                            annoAccademico: '',
                            stato: '',
                          ),
                        );
                        return Text(ed.nome);
                      },
                      onChanged: (v) {
                        if (v == null) return;
                        setState(() {
                          _edizioneId = v;
                          _triggered = false;
                        });
                        ref.invalidate(exportAllProvider);
                      },
                      options: edizioni
                          .map(
                            (e) => ShadOption(
                              value: e.id,
                              child: Text(e.nome),
                            ),
                          )
                          .toList(),
                    ),
                    loading: () => const LinearProgressIndicator(),
                    error: (_, __) =>
                        const Text('Errore caricamento edizioni'),
                  ),
                  const SizedBox(height: 8),
                  // Selettore mese
                  ShadSelect<int>(
                    placeholder: const Text('Mese *'),
                    initialValue: _mese,
                    selectedOptionBuilder: (context, value) =>
                        Text(_nomeMese(value)),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _mese = v);
                    },
                    options: List.generate(
                      12,
                      (i) => ShadOption(
                        value: i + 1,
                        child: Text(_nomeMese(i + 1)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Selettore anno
                  ShadSelect<int>(
                    placeholder: const Text('Anno *'),
                    initialValue: _anno,
                    selectedOptionBuilder: (context, value) =>
                        Text(value.toString()),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _anno = v);
                    },
                    options: [
                      _anno - 1,
                      _anno,
                      _anno + 1,
                    ]
                        .map(
                          (y) => ShadOption(
                            value: y,
                            child: Text(y.toString()),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  Semantics(
                    label: 'Genera tutti i report export',
                    button: true,
                    child: ShadButton(
                      onPressed: _edizioneId == null ? null : _generaTutti,
                      leading: const Icon(
                        Icons.table_chart_outlined,
                        size: 16,
                      ),
                      child: const Text('Genera tutti'),
                    ),
                  ),
                ],
              ),
            ),
            if (_triggered) ...[
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth > 700;
                  final cards = TipoExport.values
                      .map(
                        (tipo) => ExportJobCard(
                          tipoExport: tipo,
                          edizioneId: _edizioneId!,
                          onDownload: (jobId) => _scaricaFile(jobId, tipo),
                        ),
                      )
                      .toList();
                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (int i = 0; i < cards.length; i++) ...[
                          Expanded(child: cards[i]),
                          if (i < cards.length - 1)
                            const SizedBox(width: 12),
                        ],
                      ],
                    );
                  }
                  return Column(
                    children: [
                      for (int i = 0; i < cards.length; i++) ...[
                        cards[i],
                        if (i < cards.length - 1) const SizedBox(height: 12),
                      ],
                    ],
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _generaTutti() {
    setState(() => _triggered = true);
    ref.read(exportAllProvider.notifier).avviaAll(_edizioneId!, _mese, _anno);
  }

  Future<void> _scaricaFile(String jobId, TipoExport tipo) async {
    try {
      final bytes =
          await ref.read(exportAllProvider.notifier).scarica(jobId);
      final filename = 'export_${tipo.name}_${_mese}_$_anno.xlsx';
      downloadFileBrowser(bytes, filename);
    } catch (e) {
      if (mounted) AppSnackbar.showError(context, e);
    }
  }

  String _nomeMese(int m) {
    const nomi = [
      'Gennaio',
      'Febbraio',
      'Marzo',
      'Aprile',
      'Maggio',
      'Giugno',
      'Luglio',
      'Agosto',
      'Settembre',
      'Ottobre',
      'Novembre',
      'Dicembre',
    ];
    return nomi[m - 1];
  }
}
