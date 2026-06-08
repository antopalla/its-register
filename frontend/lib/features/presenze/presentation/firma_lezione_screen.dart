import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';
import 'package:frontend/shared/models/request/assenza_request.dart';
import 'package:frontend/shared/models/request/firma_lezione_request.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/stato_lezione_chip.dart';
import 'package:frontend/shared/widgets/studente_presenza_row.dart';

/// Schermata firma lezione per ROLE_TUTOR.
///
/// Lista studenti tutti selezionati (presenti).
/// Deseleziona: StudentePresenzaRow espansa con tipo assenza.
/// Firma: lezione passa a COMPLETATA.
class FirmaLezioneScreen extends ConsumerStatefulWidget {
  const FirmaLezioneScreen({super.key, required this.lezioneId});

  final int lezioneId;

  @override
  ConsumerState<FirmaLezioneScreen> createState() => _FirmaLezioneScreenState();
}

class _FirmaLezioneScreenState extends ConsumerState<FirmaLezioneScreen> {
  final Map<int, AssenzaRequest?> _assenze = {};
  bool _loading = false;

  StatoLezione _parseStato(String stato) => StatoLezione.fromString(stato);

  void _tornaAlCalendario() {
    if (_loading) return;
    context.go(RouteConstants.tutorCalendario);
  }

  Future<void> _firma(LezioneResponse lezione) async {
    setState(() => _loading = true);
    try {
      final assenzeList = _assenze.values
          .where((a) => a != null)
          .cast<AssenzaRequest>()
          .toList();
      await ref
          .read(lezioniProvider.notifier)
          .firma(lezione.id, FirmaLezioneRequest(assenze: assenzeList));
      if (mounted) context.go(RouteConstants.tutorCalendario);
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
    final lezioniAsync = ref.watch(lezioniProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Firma lezione'),
        leading: IconButton(
          onPressed: _loading ? null : _tornaAlCalendario,
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Torna al calendario',
        ),
      ),
      body: lezioniAsync.when(
        data: (lezioni) {
          final lezione = lezioni
              .where((l) => l.id == widget.lezioneId)
              .firstOrNull;
          if (lezione == null) {
            return const Center(child: Text('Lezione non trovata'));
          }
          final stato = _parseStato(lezione.stato);
          final iscrizioniAsync = ref.watch(
            iscrizioniEdizioneProvider(lezione.edizioneId),
          );

          return iscrizioniAsync.when(
            data: (iscrizioni) {
              final studenti = iscrizioni
                  .where((i) => i.stato == 'ATTIVA')
                  .toList();
              return _buildBody(lezione, stato, studenti);
            },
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

  Widget _buildBody(
    LezioneResponse lezione,
    StatoLezione stato,
    List<IscrizioneEdizioneResponse> studenti,
  ) {
    final isEditable = stato == StatoLezione.inCorso;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                lezione.argomento,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                '${lezione.moduloNome} • ${lezione.edizioneNome}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              StatoLezioneChip(stato: stato),
              if (!isEditable) ...[
                const SizedBox(height: 12),
                Card(
                  color: stato == StatoLezione.completata
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      stato == StatoLezione.completata
                          ? 'La lezione e completata ed e in sola lettura.'
                          : 'Per registrare le assenze la lezione deve essere in corso.',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: studenti.isEmpty
              ? const Center(child: Text('Nessuno studente iscritto'))
              : ListView.builder(
                  itemCount: studenti.length,
                  itemBuilder: (ctx, i) {
                    final s = studenti[i];
                    return StudentePresenzaRow(
                      studenteId: s.studenteId,
                      nomeCompleto: '${s.studenteNome} ${s.studenteCognome}',
                      assenzaIniziale: _assenze[s.studenteId],
                      enabled: isEditable,
                      onAssenzaCambiata: (a) =>
                          setState(() => _assenze[s.studenteId] = a),
                    );
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OutlinedButton.icon(
                  onPressed: _loading ? null : _tornaAlCalendario,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Torna indietro'),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: (!isEditable || _loading)
                      ? null
                      : () => _firma(lezione),
                  icon: _loading
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.draw),
                  label: Text(
                    stato == StatoLezione.completata
                        ? 'Lezione completata'
                        : 'Firma e completa',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
