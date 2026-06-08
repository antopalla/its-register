import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/documenti/domain/documenti_provider.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/calendario_mensile.dart';
import 'package:frontend/shared/widgets/documento_list_tile.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata lezioni e materiali per ROLE_STUDENTE.
///
/// CalendarioMensile con chip lezione.
/// Tap: apre argomento, esercizi, lista materiali scaricabili.
class LezioniMaterialiScreen extends ConsumerStatefulWidget {
  const LezioniMaterialiScreen({super.key});

  @override
  ConsumerState<LezioniMaterialiScreen> createState() =>
      _LezioniMaterialiScreenState();
}

class _LezioniMaterialiScreenState
    extends ConsumerState<LezioniMaterialiScreen> {
  List<LezioneResponse> _lezioniGiorno = [];

  @override
  Widget build(BuildContext context) {
    final lezioniAsync = ref.watch(lezioniProvider);

    return WebContentArea(
      child: lezioniAsync.when(
        data: (lezioni) => Column(
          children: [
            CalendarioMensile(
              lezioni: lezioni,
              modalita: ModalitaCalendario.studente,
              onGiornoSelezionato: (list) {
                setState(() => _lezioniGiorno = list);
              },
            ),
            if (_lezioniGiorno.isNotEmpty) ...[
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: _lezioniGiorno.length,
                  itemBuilder: (ctx, i) {
                    final l = _lezioniGiorno[i];
                    return ExpansionTile(
                      title: Text(l.argomento),
                      subtitle: Text(l.moduloNome),
                      children: [
                        if (l.esercizi != null)
                          ListTile(
                            title: const Text('Esercizi'),
                            subtitle: Text(l.esercizi!),
                            dense: true,
                          ),
                        _MaterialiLezione(lezioneId: l.id),
                      ],
                    );
                  },
                ),
              ),
            ],
          ],
        ),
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

/// Widget che carica e mostra i materiali DISPONIBILI per una singola lezione.
///
/// Usa [materialiLezioneProvider] (FutureProvider.family) per ottenere
/// i dati dall'endpoint /api/documenti/lezione/{lezioneId}/materiali
/// accessibile anche allo STUDENTE.
class _MaterialiLezione extends ConsumerStatefulWidget {
  const _MaterialiLezione({required this.lezioneId});

  final int lezioneId;

  @override
  ConsumerState<_MaterialiLezione> createState() => _MaterialiLezioneState();
}

class _MaterialiLezioneState extends ConsumerState<_MaterialiLezione> {
  /// Progresso download per documento: id su valore 0.0-1.0, null se non in corso.
  final Map<int, double?> _progress = {};

  Future<void> _scarica(int documentoId, String nome) async {
    setState(() => _progress[documentoId] = 0.0);
    try {
      final bytes = await ref
          .read(documentiProvider.notifier)
          .scarica(documentoId);
      downloadFileBrowser(bytes, nome);
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _progress.remove(documentoId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final materialiAsync = ref.watch(materialiLezioneProvider(widget.lezioneId));
    return materialiAsync.when(
      data: (docs) {
        if (docs.isEmpty) {
          return const ListTile(
            title: Text('Nessun materiale'),
            dense: true,
          );
        }
        return Column(
          children: docs
              .map((d) => DocumentoListTile(
                    documento: d,
                    downloadProgress: _progress[d.id],
                    onDownload: _progress.containsKey(d.id)
                        ? null
                        : () => _scarica(d.id, d.nome),
                  ))
              .toList(),
        );
      },
      loading: () => const LinearProgressIndicator(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}
