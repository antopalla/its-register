import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/admin/domain/edizione_detail_provider.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/monte_ore_badge.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata lista studenti per ROLE_TUTOR.
///
/// Lista con MonteOreBadge. Filtro soglia.
/// Tap su studente: apre la scheda individuale.
class StudentiScreen extends ConsumerStatefulWidget {
  const StudentiScreen({super.key});

  @override
  ConsumerState<StudentiScreen> createState() => _StudentiScreenState();
}

class _StudentiScreenState extends ConsumerState<StudentiScreen> {
  double _soglia = 20.0;
  bool _soloInSoglia = false;

  @override
  Widget build(BuildContext context) {
    final utentiAsync = ref.watch(utentiAttiviProvider);
    final edizioniAsync = ref.watch(edizioniProvider);
    final edizioneSelezionata = ref.watch(edizioneCalendarioProvider);
    final AsyncValue<List<IscrizioneEdizioneResponse>> iscrizioniAsync =
        edizioneSelezionata == null
        ? const AsyncData(<IscrizioneEdizioneResponse>[])
        : ref.watch(edizioneStudentiProvider(edizioneSelezionata));

    ref.listen(edizioniProvider, (prev, next) {
      next.whenData((edizioni) {
        if (edizioni.isNotEmpty &&
            ref.read(edizioneCalendarioProvider) == null) {
          ref.read(edizioneCalendarioProvider.notifier).impostaEdizione(edizioni.first.id);
        }
      });
    });

    if (edizioneSelezionata == null) {
      edizioniAsync.whenData((edizioni) {
        if (edizioni.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && ref.read(edizioneCalendarioProvider) == null) {
              ref.read(edizioneCalendarioProvider.notifier).impostaEdizione(edizioni.first.id);
            }
          });
        }
      });
    }

    return WebContentArea(
      child: Column(
        children: [
          edizioniAsync.when(
            data: (edizioni) => edizioni.isEmpty
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: DropdownButtonFormField<int>(
                      key: ValueKey(edizioneSelezionata),
                      decoration: const InputDecoration(
                        labelText: 'Edizione',
                        border: OutlineInputBorder(),
                        isDense: true,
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
                        ref.read(edizioneCalendarioProvider.notifier).impostaEdizione(value);
                      },
                    ),
                  ),
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => TextButton.icon(
              onPressed: () => ref.invalidate(edizioniProvider),
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Ricarica edizioni'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Soglia: ${_soglia.toStringAsFixed(0)}h',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                Slider(
                  value: _soglia,
                  min: 0,
                  max: 100,
                  divisions: 20,
                  onChanged: (v) => setState(() => _soglia = v),
                ),
                Switch(
                  value: _soloInSoglia,
                  onChanged: (v) => setState(() => _soloInSoglia = v),
                ),
                const Text('Solo in soglia'),
              ],
            ),
          ),
          Expanded(
            child: utentiAsync.when(
              data: (utenti) => iscrizioniAsync.when(
                data: (iscrizioni) {
                  if (edizioneSelezionata == null) {
                    return const Center(child: Text('Seleziona un\'edizione'));
                  }

                  final studentiIds = iscrizioni
                      .map((iscrizione) => iscrizione.studenteId)
                      .toSet();
                  final studenti =
                      utenti
                          .where(
                            (utente) =>
                                utente.ruolo == 'STUDENTE' &&
                                utente.attivo &&
                                studentiIds.contains(utente.id),
                          )
                          .toList()
                        ..sort(
                          (a, b) => '${a.cognome} ${a.nome}'.compareTo(
                            '${b.cognome} ${b.nome}',
                          ),
                        );

                  if (studenti.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nessuno studente iscritto all\'edizione selezionata',
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: studenti.length,
                    itemBuilder: (ctx, i) =>
                        _StudenteTile(studente: studenti[i], soglia: _soglia),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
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
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => ref.invalidate(
                          edizioneStudentiProvider(edizioneSelezionata!),
                        ),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Riprova'),
                      ),
                    ],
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
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudenteTile extends StatelessWidget {
  const _StudenteTile({required this.studente, required this.soglia});

  final UtenteResponse studente;
  final double soglia;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text(
          studente.nome.isNotEmpty ? studente.nome[0].toUpperCase() : '?',
        ),
      ),
      title: Text('${studente.nome} ${studente.cognome}'),
      subtitle: Text('Anno ${studente.annoCorso ?? '-'}'),
      trailing: MonteOreBadge(
        oreAssenza: studente.oreAssenza ?? 0.0,
        soglia: soglia,
      ),
      onTap: () {
        showDialog<void>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text('${studente.nome} ${studente.cognome}'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Username: ${studente.username}'),
                Text('Email: ${studente.email}'),
                Text('Anno: ${studente.annoCorso ?? '-'}'),
                if (studente.cf != null) Text('CF: ${studente.cf}'),
                const SizedBox(height: 8),
                Text(
                  'Ore assenza: ${(studente.oreAssenza ?? 0.0).toStringAsFixed(1)}h',
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Chiudi'),
              ),
            ],
          ),
        );
      },
    );
  }
}
