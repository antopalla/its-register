import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/documenti/domain/documenti_provider.dart';
import 'package:frontend/shared/models/response/documento_response.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/documento_list_tile.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/utils/web_download.dart';

/// Schermata condivisione documenti per ROLE_TUTOR/DOCENTE.
///
/// Upload materiali didattici per lezione/modulo.
/// Lista materiali con download e progress indicator.
class FileShareScreen extends ConsumerStatefulWidget {
  const FileShareScreen({super.key, this.initialLezioneId});

  final int? initialLezioneId;

  @override
  ConsumerState<FileShareScreen> createState() => _FileShareScreenState();
}

class _FileShareScreenState extends ConsumerState<FileShareScreen> {
  int? _lezioneId;
  bool _uploading = false;
  String? _lastLoadKey;

  @override
  void initState() {
    super.initState();
    _lezioneId = widget.initialLezioneId;
  }

  Future<void> _ricaricaMateriali(List<LezioneResponse> lezioni) async {
    final lezioneIds = _lezioneId != null
        ? <int>[_lezioneId!]
        : lezioni.map((lezione) => lezione.id).toList();
    final loadKey = '${_lezioneId ?? 'all'}:${lezioneIds.join(',')}';
    if (_lastLoadKey == loadKey) return;

    _lastLoadKey = loadKey;
    await ref
        .read(documentiProvider.notifier)
        .ottieniMaterialiPerLezioni(lezioneIds);
  }

  void _scheduleMaterialiLoad(List<LezioneResponse> lezioni) {
    final lezioneIds = _lezioneId != null
        ? <int>[_lezioneId!]
        : lezioni.map((lezione) => lezione.id).toList();
    final loadKey = '${_lezioneId ?? 'all'}:${lezioneIds.join(',')}';
    if (_lastLoadKey == loadKey) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _ricaricaMateriali(lezioni);
    });
  }

  Future<void> _upload() async {
    if (_lezioneId == null) {
      AppSnackbar.showWarning(context, 'Seleziona prima una lezione');
      return;
    }

    final result = await FilePicker.platform.pickFiles();
    if (result == null || result.files.isEmpty) return;
    final file = result.files.first;
    final lezioni =
        ref.read(lezioniProvider).valueOrNull ?? const <LezioneResponse>[];

    setState(() => _uploading = true);
    try {
      await ref
          .read(documentiProvider.notifier)
          .upload(file: file, lezioneId: _lezioneId);
      _lastLoadKey = null;
      await _ricaricaMateriali(lezioni);
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _eliminaDocumento(
    DocumentoResponse documento,
    List<LezioneResponse> lezioni,
  ) async {
    final conferma = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Elimina documento'),
        content: Text('Vuoi eliminare "${documento.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Annulla'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Elimina'),
          ),
        ],
      ),
    );

    if (conferma != true || !mounted) return;

    try {
      await ref.read(documentiProvider.notifier).elimina(documento.id);
      _lastLoadKey = null;
      await _ricaricaMateriali(lezioni);
      if (!mounted) return;
      AppSnackbar.showSuccess(context, 'Documento eliminato');
    } catch (e) {
      if (!mounted) return;
      AppSnackbar.showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final documentiAsync = ref.watch(documentiProvider);
    final lezioniAsync = ref.watch(lezioniProvider);
    final uploadProgress = ref.watch(uploadProgressProvider);
    final edizioneSelezionata = ref.watch(edizioneCalendarioProvider);
    final AsyncValue<List<EdizioneResponse>> edizioniAsync =
        authState.ruolo == 'TUTOR'
        ? ref.watch(edizioniProvider)
        : const AsyncData(<EdizioneResponse>[]);

    if (authState.ruolo == 'TUTOR') {
      edizioniAsync.whenData((edizioni) {
        if (edizioni.isEmpty || edizioneSelezionata != null) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ref.read(edizioneCalendarioProvider.notifier).impostaEdizione(edizioni.first.id);
        });
      });
    }

    lezioniAsync.whenData(_scheduleMaterialiLoad);

    return WebContentArea(
      child: Stack(
        children: [
          Column(
            children: [
              if (authState.ruolo == 'TUTOR')
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: edizioniAsync.when(
                    data: (edizioni) => edizioni.isEmpty
                        ? const SizedBox.shrink()
                        : DropdownButtonFormField<int>(
                            key: ValueKey(edizioneSelezionata),
                            decoration: const InputDecoration(
                              labelText: 'Edizione',
                              isDense: true,
                              border: OutlineInputBorder(),
                            ),
                            initialValue: edizioneSelezionata,
                            items: edizioni
                                .map(
                                  (edizione) => DropdownMenuItem(
                                    value: edizione.id,
                                    child: Text(edizione.nome),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              final edizioneNotifier = ref.read(
                                edizioneCalendarioProvider.notifier,
                              );
                              edizioneNotifier.impostaEdizione(value);
                              setState(() {
                                _lezioneId = null;
                                _lastLoadKey = null;
                              });
                            },
                          ),
                    loading: () => const LinearProgressIndicator(),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: lezioniAsync.when(
                  data: (lezioni) => DropdownButtonFormField<int?>(
                    key: ValueKey(_lezioneId),
                    decoration: const InputDecoration(
                      labelText: 'Filtra per lezione (opzionale)',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    initialValue: _lezioneId,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Tutte')),
                      ...lezioni.map(
                        (l) => DropdownMenuItem(
                          value: l.id,
                          child: Text(
                            '${DateFormatter.fromIsoShort(l.data)} - ${l.argomento}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                    onChanged: (v) {
                      setState(() {
                        _lezioneId = v;
                        _lastLoadKey = null;
                      });
                      _scheduleMaterialiLoad(lezioni);
                    },
                  ),
                  loading: () => const LinearProgressIndicator(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ),
              if (uploadProgress != null)
                LinearProgressIndicator(value: uploadProgress),
              Expanded(
                child: documentiAsync.when(
                  data: (documenti) {
                    final filtrati = _lezioneId != null
                        ? documenti
                              .where((d) => d.lezioneId == _lezioneId)
                              .toList()
                        : documenti;
                    if (filtrati.isEmpty) {
                      return const Center(child: Text('Nessun materiale'));
                    }
                    final lezioniCorrenti =
                        lezioniAsync.valueOrNull ?? const <LezioneResponse>[];
                    return ListView.builder(
                      itemCount: filtrati.length,
                      itemBuilder: (ctx, i) => DocumentoListTile(
                        documento: filtrati[i],
                        onDelete: authState.ruolo == 'TUTOR'
                            ? () => _eliminaDocumento(
                                filtrati[i],
                                lezioniCorrenti,
                              )
                            : null,
                        onDownload: () async {
                          try {
                            final bytes = await ref
                                .read(documentiProvider.notifier)
                                .scarica(filtrati[i].id);
                            downloadFileBrowser(bytes, filtrati[i].nome);
                          } catch (e) {
                            if (context.mounted) {
                              AppSnackbar.showError(context, e);
                            }
                          }
                        },
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        AppSnackbar.messageFor(e),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton.extended(
              onPressed: _uploading ? null : _upload,
              icon: _uploading
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.upload),
              label: Text(
                _uploading
                    ? 'Caricamento...'
                    : authState.ruolo == 'TUTOR'
                    ? 'Carica su lezione'
                    : 'Carica file',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
