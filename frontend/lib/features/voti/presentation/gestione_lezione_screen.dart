import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/documenti/domain/documenti_provider.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/documento_list_tile.dart';
import 'package:file_picker/file_picker.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/utils/web_download.dart';

/// Schermata gestione lezione per ROLE_DOCENTE.
///
/// Inserimento argomento + esercizi. Upload materiali con progress.
class GestioneLezioneScreen extends ConsumerStatefulWidget {
  const GestioneLezioneScreen({super.key, required this.lezioneId});

  final int lezioneId;

  @override
  ConsumerState<GestioneLezioneScreen> createState() =>
      _GestioneLezioneScreenState();
}

class _GestioneLezioneScreenState extends ConsumerState<GestioneLezioneScreen> {
  final _argomentoCtrl = TextEditingController();
  final _eserciziCtrl = TextEditingController();
  bool _loading = false;
  bool _uploading = false;

  void _showSnack(String message, {Color? color}) {
    AppSnackbar.showMessage(context, message, backgroundColor: color);
  }

  @override
  void initState() {
    super.initState();
    // Precarica i documenti esistenti per questa lezione all'apertura dello schermo.
    // Pre-popola i controller argomento/esercizi appena i dati sono disponibili.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(documentiProvider.notifier).ottieniPerLezione(widget.lezioneId);
      final lezioniState = ref.read(lezioniProvider);
      final lezione = lezioniState.valueOrNull
          ?.where((l) => l.id == widget.lezioneId)
          .firstOrNull;
      if (lezione != null && _argomentoCtrl.text.isEmpty) {
        _argomentoCtrl.text = lezione.argomento;
        _eserciziCtrl.text = lezione.esercizi ?? '';
      }
    });
  }

  @override
  void dispose() {
    _argomentoCtrl.dispose();
    _eserciziCtrl.dispose();
    super.dispose();
  }

  Future<void> _salvaLezione(LezioneResponse lezione) async {
    if (_argomentoCtrl.text.trim().isEmpty) {
      _showSnack('Argomento obbligatorio');
      return;
    }
    setState(() => _loading = true);
    try {
      await ref
          .read(lezioniProvider.notifier)
          .aggiornaArgomento(
            lezione.id,
            _argomentoCtrl.text.trim(),
            _eserciziCtrl.text.trim().isEmpty
                ? null
                : _eserciziCtrl.text.trim(),
          );
      if (mounted) {
        _showSnack('Lezione aggiornata', color: Colors.green);
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppSnackbar.messageFor(e), color: Colors.red);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _uploadMateriale(LezioneResponse lezione) async {
    final result = await FilePicker.platform.pickFiles(withData: true);
    if (result == null || result.files.isEmpty) return;
    setState(() => _uploading = true);
    try {
      await ref
          .read(documentiProvider.notifier)
          .upload(
            file: result.files.first,
            lezioneId: lezione.id,
            moduloId: lezione.moduloId,
          );
      if (mounted) {
        _showSnack('Materiale caricato', color: Colors.green);
      }
    } catch (e) {
      if (mounted) {
        _showSnack(AppSnackbar.messageFor(e), color: Colors.red);
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lezioniAsync = ref.watch(lezioniProvider);
    final documentiAsync = ref.watch(documentiProvider);
    final uploadProgress = ref.watch(uploadProgressProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Gestione Lezione')),
      body: lezioniAsync.when(
        data: (lezioni) {
          final lezione = lezioni
              .where((l) => l.id == widget.lezioneId)
              .firstOrNull;
          if (lezione == null) {
            return const Center(child: Text('Lezione non trovata'));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      '${lezione.moduloNome} • ${DateFormatter.fromIso(lezione.data)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const ValueKey('lezione_argomento'),
                  controller: _argomentoCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Argomento *',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  key: const ValueKey('lezione_note'),
                  controller: _eserciziCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Esercizi / note (opzionale)',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  key: const ValueKey('lezione_salva_btn'),
                  onPressed: _loading ? null : () => _salvaLezione(lezione),
                  child: _loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Salva'),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Materiali',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    IconButton(
                      onPressed: _uploading
                          ? null
                          : () => _uploadMateriale(lezione),
                      icon: _uploading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.upload),
                      tooltip: 'Carica materiale',
                    ),
                  ],
                ),
                if (uploadProgress != null)
                  LinearProgressIndicator(value: uploadProgress),
                documentiAsync.when(
                  data: (docs) {
                    final filtrati = docs
                        .where((d) => d.lezioneId == lezione.id)
                        .toList();
                    if (filtrati.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(8),
                        child: Text('Nessun materiale caricato'),
                      );
                    }
                    return Column(
                      children: filtrati
                          .map(
                            (d) => DocumentoListTile(
                              documento: d,
                              onDownload: () async {
                                try {
                                  final bytes = await ref
                                      .read(documentiProvider.notifier)
                                      .scarica(d.id);
                                  downloadFileBrowser(bytes, d.nome);
                                } catch (e) {
                                  if (mounted) {
                                    _showSnack(
                                      'Errore download: $e',
                                      color: Colors.red,
                                    );
                                  }
                                }
                              },
                            ),
                          )
                          .toList(),
                    );
                  },
                  loading: () => const LinearProgressIndicator(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ],
            ),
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
    );
  }
}
