import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/models/response/import_result_response.dart';
import 'package:frontend/shared/widgets/import_error_table.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata import massivo utenti da file CSV/XLSX.
///
/// Supporta sia "Elenco Personale" (senza edizione obbligatoria) che
/// "Elenco Partecipanti" (richiede edizione). Dopo l'import mostra il riepilogo
/// con eventuali errori, avvertimenti e pulsanti download ZIP credenziali.
class ImportMassivoScreen extends ConsumerStatefulWidget {
  const ImportMassivoScreen({super.key});

  @override
  ConsumerState<ImportMassivoScreen> createState() =>
      _ImportMassivoScreenState();
}

class _ImportMassivoScreenState extends ConsumerState<ImportMassivoScreen> {
  PlatformFile? _fileScelto;
  bool _loading = false;
  bool _downloadingZip = false;
  ImportResultResponse? _risultato;
  String? _errorMessage;
  int? _edizioneId;

  /// Apre il file picker per scegliere un file CSV o XLSX.
  Future<void> _scegliFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xlsx'],
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _fileScelto = result.files.first;
        _risultato = null;
        _errorMessage = null;
      });
    }
  }

  /// Avvia l'import del file selezionato.
  ///
  /// [edizioneId] è opzionale: il backend lo richiede solo per Elenco Partecipanti.
  Future<void> _importa() async {
    if (_fileScelto == null) return;
    setState(() {
      _loading = true;
      _risultato = null;
      _errorMessage = null;
    });
    try {
      final risultato = await ref
          .read(utentiProvider.notifier)
          .importa(_fileScelto!, _edizioneId);
      setState(() => _risultato = risultato);
    } catch (e) {
      setState(() => _errorMessage = 'Errore durante l\'import: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Scarica il ZIP credenziali dal backend e propone il download al browser.
  Future<void> _scaricaZip(String zipUrl, String filename) async {
    setState(() => _downloadingZip = true);
    try {
      final bytes =
          await ref.read(utentiProvider.notifier).scaricaZipImport(zipUrl);
      downloadFileBrowser(bytes, filename);
    } catch (e) {
      if (mounted) setState(() => _errorMessage = 'Errore download: $e');
    } finally {
      if (mounted) setState(() => _downloadingZip = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final edizioniAsync = ref.watch(edizioniProvider);
    final risultato = _risultato;

    return WebContentArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Sezione upload ---
            ShadCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Import Massivo Utenti',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Formati supportati: CSV, XLSX (Elenco Personale / Elenco Partecipanti)',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),

                  // Dropdown edizione (opzionale per Personale)
                  edizioniAsync.when(
                    data: (edizioni) => ShadSelect<int>(
                      placeholder: const Text(
                          'Edizione (obbligatoria solo per Elenco Partecipanti)'),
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
                      onChanged: (v) => setState(() => _edizioneId = v),
                      options: edizioni
                          .map((e) => ShadOption(
                                value: e.id,
                                child: Text(e.nome),
                              ))
                          .toList(),
                    ),
                    loading: () => const LinearProgressIndicator(),
                    error: (_, __) =>
                        const Text('Errore caricamento edizioni'),
                  ),
                  const SizedBox(height: 16),

                  // Riga selezione file
                  Row(
                    children: [
                      ShadButton.outline(
                        onPressed: _loading ? null : _scegliFile,
                        leading: const Icon(Icons.attach_file, size: 16),
                        child: const Text('Scegli file'),
                      ),
                      const SizedBox(width: 12),
                      if (_fileScelto != null)
                        Expanded(
                          child: Text(
                            _fileScelto!.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // --- Errore generico ---
            if (_errorMessage != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Text(
                  _errorMessage!,
                  style: TextStyle(color: Colors.red.shade700),
                ),
              ),

            // --- Pulsante avvia import ---
            const SizedBox(height: 4),
            ShadButton(
              onPressed: (_loading || _fileScelto == null) ? null : _importa,
              leading: _loading
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.upload, size: 16),
              child: Text(_loading ? 'Importazione...' : 'Avvia import'),
            ),

            // --- Risultato import ---
            if (risultato != null) ...[
              const SizedBox(height: 16),

              // Badge riepilogo
              Row(
                children: [
                  ShadBadge(
                    child: Text(
                        'Totale righe: ${risultato.totaleRighe}'),
                  ),
                  const SizedBox(width: 8),
                  ShadBadge(
                    backgroundColor: Colors.green.shade600,
                    child:
                        Text('Importati: ${risultato.importati}'),
                  ),
                  if (risultato.errori.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    ShadBadge(
                      backgroundColor: Colors.red.shade600,
                      child: Text('Errori: ${risultato.errori.length}'),
                    ),
                  ],
                  if (risultato.avvertimenti.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    ShadBadge(
                      backgroundColor: Colors.orange.shade600,
                      child: Text(
                          'Avvertimenti: ${risultato.avvertimenti.length}'),
                    ),
                  ],
                ],
              ),

              // Errori
              if (risultato.errori.isNotEmpty) ...[
                const SizedBox(height: 12),
                ShadCard(
                  padding: const EdgeInsets.all(16),
                  child: ImportErrorTable(risultato: risultato),
                ),
              ],

              // Avvertimenti (righe saltate)
              if (risultato.avvertimenti.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    border: Border.all(color: Colors.amber.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${risultato.avvertimenti.length} righe saltate (ruolo non mappato):',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Colors.orange.shade800,
                            ),
                      ),
                      const SizedBox(height: 8),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columnSpacing: 16,
                          headingRowHeight: 36,
                          dataRowMinHeight: 32,
                          dataRowMaxHeight: 48,
                          columns: const [
                            DataColumn(label: Text('Riga')),
                            DataColumn(label: Text('Ruolo rilevato')),
                            DataColumn(label: Text('Messaggio')),
                          ],
                          rows: risultato.avvertimenti
                              .map(
                                (w) => DataRow(cells: [
                                  DataCell(Text('${w.riga}')),
                                  DataCell(Text(w.ruoloRilevato)),
                                  DataCell(
                                    ConstrainedBox(
                                      constraints: const BoxConstraints(
                                          maxWidth: 200),
                                      child: Text(
                                        w.messaggio,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ]),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Download ZIP credenziali
              if (risultato.zipUrlPersonale != null ||
                  risultato.zipUrlStudenti != null) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (risultato.zipUrlPersonale != null)
                      ShadButton.outline(
                        onPressed: _downloadingZip
                            ? null
                            : () => _scaricaZip(
                                  risultato.zipUrlPersonale!,
                                  'credenziali_personale.zip',
                                ),
                        leading: const Icon(Icons.download, size: 16),
                        child: const Text('Scarica credenziali personale'),
                      ),
                    if (risultato.zipUrlPersonale != null &&
                        risultato.zipUrlStudenti != null)
                      const SizedBox(width: 12),
                    if (risultato.zipUrlStudenti != null)
                      ShadButton.outline(
                        onPressed: _downloadingZip
                            ? null
                            : () => _scaricaZip(
                                  risultato.zipUrlStudenti!,
                                  'credenziali_studenti.zip',
                                ),
                        leading: const Icon(Icons.download, size: 16),
                        child: const Text('Scarica credenziali studenti'),
                      ),
                  ],
                ),
              ],
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
