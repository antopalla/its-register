import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/voti/domain/voti_provider.dart';
import 'package:frontend/shared/models/enums/tipo_voto.dart';
import 'package:frontend/shared/models/request/voto_request.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/models/response/voto_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata voti per ROLE_DOCENTE.
///
/// Tabella studenti. Colonne IN_ITINERE / FINALE / note.
/// Celle editabili inline. Salvataggio ottimistico.
class VotiModuloScreen extends ConsumerWidget {
  const VotiModuloScreen({super.key, required this.moduloId});

  final int moduloId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final votiAsync = ref.watch(votiProvider);
    final utentiAsync = ref.watch(utentiProvider);
    final edizioneId = ref.watch(edizioneIdPerModuloProvider(moduloId));
    final iscrizioniAsync = edizioneId != null
        ? ref.watch(iscrizioniEdizioneProvider(edizioneId))
        : const AsyncData<List<IscrizioneEdizioneResponse>>([]);

    return Scaffold(
      appBar: AppBar(title: const Text('Voti Modulo')),
      body: votiAsync.when(
        data: (voti) => utentiAsync.when(
          data: (utenti) {
            final iscrizioni = iscrizioniAsync.valueOrNull ?? [];
            final idsIscritti = iscrizioni.map((i) => i.studenteId).toSet();
            final studenti = utenti
                .where((u) =>
                    u.ruolo == 'STUDENTE' &&
                    u.attivo &&
                    (edizioneId == null || idsIscritti.contains(u.id)))
                .toList();
            if (studenti.isEmpty) {
              return const Center(child: Text('Nessuno studente'));
            }
            return ListView.builder(
              itemCount: studenti.length,
              itemBuilder: (ctx, i) {
                final s = studenti[i];
                final votiStudente =
                    voti.where((v) => v.studenteId == s.id).toList();
                return _VotoStudenteRow(
                  studente: s,
                  moduloId: moduloId,
                  votiStudente: votiStudente,
                );
              },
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

class _VotoStudenteRow extends ConsumerStatefulWidget {
  const _VotoStudenteRow({
    required this.studente,
    required this.moduloId,
    required this.votiStudente,
  });

  final UtenteResponse studente;
  final int moduloId;
  final List<VotoResponse> votiStudente;

  @override
  ConsumerState<_VotoStudenteRow> createState() => _VotoStudenteRowState();
}

class _VotoStudenteRowState extends ConsumerState<_VotoStudenteRow> {
  bool _loading = false;

  VotoResponse? _votoPerTipo(TipoVoto tipo) => widget.votiStudente
      .where((v) => TipoVoto.fromString(v.tipo) == tipo)
      .firstOrNull;

  Future<void> _inserisciVoto(TipoVoto tipo, double valore) async {
    setState(() => _loading = true);
    try {
      await ref.read(votiProvider.notifier).inserisci(
            VotoRequest(
              studenteId: widget.studente.id,
              moduloId: widget.moduloId,
              valore: valore,
              tipo: tipo,
            ),
          );
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final votoInItinere = _votoPerTipo(TipoVoto.inItinere);
    final votoFinale = _votoPerTipo(TipoVoto.finale);

    return ListTile(
      title: Text('${widget.studente.nome} ${widget.studente.cognome}'),
      subtitle: Row(
        children: [
          _VotoChip(
            etichetta: 'Itinere',
            voto: votoInItinere?.valore,
            onInserisci: () => _mostraDialogVoto(TipoVoto.inItinere),
          ),
          const SizedBox(width: 8),
          _VotoChip(
            etichetta: 'Finale',
            voto: votoFinale?.valore,
            onInserisci: () => _mostraDialogVoto(TipoVoto.finale),
          ),
        ],
      ),
      trailing: _loading
          ? const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
    );
  }

  Future<void> _mostraDialogVoto(TipoVoto tipo) async {
    final ctrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Inserisci voto ${tipo.name}'),
        content: TextField(
          controller: ctrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Voto (0.0 - 10.0)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annulla'),
          ),
          ElevatedButton(
            onPressed: () {
              final v = double.tryParse(ctrl.text);
              if (v != null && v >= 0 && v <= 10) {
                Navigator.of(context).pop();
                _inserisciVoto(tipo, v);
              }
            },
            child: const Text('Salva'),
          ),
        ],
      ),
    );
    ctrl.dispose();
  }
}

class _VotoChip extends StatelessWidget {
  const _VotoChip({
    required this.etichetta,
    required this.voto,
    required this.onInserisci,
  });

  final String etichetta;
  final double? voto;
  final VoidCallback onInserisci;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onInserisci,
      child: Chip(
        label: Text(
          voto != null
              ? '$etichetta: ${voto!.toStringAsFixed(1)}'
              : '$etichetta: --',
          style: TextStyle(
            fontSize: 12,
            color: voto != null ? Colors.black : Colors.grey,
          ),
        ),
        backgroundColor: voto != null
            ? Colors.green.shade50
            : Colors.grey.shade100,
      ),
    );
  }
}
