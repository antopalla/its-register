import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/features/admin/domain/edizione_detail_provider.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/date_time_picker_field.dart';
import 'package:frontend/shared/widgets/monte_ore_badge.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata registro presenze per ROLE_TUTOR.
///
/// Vista matriciale: studente x giorno.
/// Ore Assenza badge colorato in base alla soglia (slider 1-200).
/// X rossa se lo studente era assente/in ritardo per quella lezione.
class RegistroPresenzeScreen extends ConsumerStatefulWidget {
  const RegistroPresenzeScreen({super.key});

  @override
  ConsumerState<RegistroPresenzeScreen> createState() =>
      _RegistroPresenzeScreenState();
}

class _RegistroPresenzeScreenState
    extends ConsumerState<RegistroPresenzeScreen> {
  DateTime? _dataDa;
  DateTime? _dataA;
  double _soglia = 20.0;
  bool _soloInSoglia = false;

  @override
  Widget build(BuildContext context) {
    final lezioniAsync = ref.watch(lezioniProvider);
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
          // Dropdown edizione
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
                            (e) => DropdownMenuItem(
                              value: e.id,
                              child: Text(e.nome),
                            ),
                          )
                          .toList(),
                      onChanged: (v) =>
                          ref.read(edizioneCalendarioProvider.notifier).impostaEdizione(v),
                    ),
                  ),
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => TextButton.icon(
              onPressed: () => ref.invalidate(edizioniProvider),
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Ricarica edizioni'),
            ),
          ),
          // Filtri data
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 220,
                  child: DatePickerField(
                    label: 'Da',
                    value: _dataDa,
                    lastDate: _dataA ?? DateTime(2100),
                    onChanged: (value) {
                      setState(() {
                        _dataDa = value;
                        if (_dataDa != null &&
                            _dataA != null &&
                            _dataDa!.isAfter(_dataA!)) {
                          _dataA = _dataDa;
                        }
                      });
                    },
                  ),
                ),
                SizedBox(
                  width: 220,
                  child: DatePickerField(
                    label: 'A',
                    value: _dataA,
                    firstDate: _dataDa ?? DateTime(2000),
                    onChanged: (value) {
                      setState(() {
                        _dataA = value;
                        if (_dataDa != null &&
                            _dataA != null &&
                            _dataA!.isBefore(_dataDa!)) {
                          _dataDa = _dataA;
                        }
                      });
                    },
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: _dataDa == null && _dataA == null
                      ? null
                      : () => setState(() {
                          _dataDa = null;
                          _dataA = null;
                        }),
                  icon: const Icon(Icons.close, size: 16),
                  label: const Text('Reset periodo'),
                ),
              ],
            ),
          ),
          // Filtro soglia
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                Text(
                  'Soglia: ${_soglia.toStringAsFixed(0)}h',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Expanded(
                  child: Slider(
                    value: _soglia,
                    min: 1,
                    max: 200,
                    divisions: 199,
                    label: '${_soglia.toStringAsFixed(0)}h',
                    onChanged: (v) => setState(() => _soglia = v),
                  ),
                ),
                Switch(
                  value: _soloInSoglia,
                  onChanged: (v) => setState(() => _soloInSoglia = v),
                ),
                const Text('Solo in soglia'),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: lezioniAsync.when(
              data: (lezioni) => utentiAsync.when(
                data: (utenti) => iscrizioniAsync.when(
                  data: (iscrizioni) {
                    final studentiIds = iscrizioni
                        .map((iscrizione) => iscrizione.studenteId)
                        .toSet();
                    final tuttiStudenti =
                        utenti
                            .where(
                              (u) =>
                                  u.ruolo == 'STUDENTE' &&
                                  u.attivo &&
                                  studentiIds.contains(u.id),
                            )
                            .toList()
                          ..sort(
                            (a, b) => '${a.cognome} ${a.nome}'.compareTo(
                              '${b.cognome} ${b.nome}',
                            ),
                          );

                    final studenti = _soloInSoglia
                        ? tuttiStudenti
                            .where((s) => (s.oreAssenza ?? 0.0) >= _soglia)
                            .toList()
                        : tuttiStudenti;

                    if (edizioneSelezionata == null) {
                      return const Center(
                        child: Text('Seleziona un\'edizione'),
                      );
                    }

                    if (studenti.isEmpty) {
                      return Center(
                        child: Text(
                          _soloInSoglia
                              ? 'Nessuno studente supera la soglia di ${_soglia.toStringAsFixed(0)}h'
                              : 'Nessuno studente iscritto all\'edizione selezionata',
                        ),
                      );
                    }

                    final lezioniComplete =
                        lezioni
                            .where(
                              (lezione) =>
                                  lezione.stato == 'COMPLETATA' &&
                                  lezione.edizioneId == edizioneSelezionata &&
                                  _isLezioneNelPeriodo(lezione),
                            )
                            .toList()
                          ..sort((a, b) => a.data.compareTo(b.data));

                    if (lezioniComplete.isEmpty) {
                      return const Center(
                        child: Text(
                          'Nessuna lezione completata nel periodo selezionato',
                        ),
                      );
                    }

                    final lezioniMostrate = lezioniComplete.take(10).toList();

                    // Pre-carica set assenti per ogni lezione mostrata
                    final Map<int, Set<int>> assenzePerLezione = {};
                    for (final lezione in lezioniMostrate) {
                      final asyncVal =
                          ref.watch(assenzaLezioneProvider(lezione.id));
                      assenzePerLezione[lezione.id] =
                          asyncVal.valueOrNull ?? const {};
                    }

                    return SingleChildScrollView(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: [
                            const DataColumn(label: Text('Studente')),
                            const DataColumn(label: Text('Ore Assenza')),
                            ...lezioniMostrate.map(
                              (l) => DataColumn(
                                label: Text(
                                  DateFormatter.fromIsoShort(l.data),
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                            ),
                          ],
                          rows: studenti
                              .map(
                                (s) => DataRow(
                                  cells: [
                                    DataCell(
                                      Text(
                                        '${s.nome} ${s.cognome}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    DataCell(
                                      MonteOreBadge(
                                        oreAssenza: s.oreAssenza ?? 0.0,
                                        soglia: _soglia,
                                      ),
                                    ),
                                    ...lezioniMostrate.map(
                                      (l) {
                                        final assenti =
                                            assenzePerLezione[l.id] ?? {};
                                        final assente = assenti.contains(s.id);
                                        return DataCell(
                                          assente
                                              ? const Icon(
                                                  Icons.close,
                                                  color: Colors.red,
                                                  size: 16,
                                                )
                                              : const Icon(
                                                  Icons.check_circle,
                                                  color: Colors.green,
                                                  size: 16,
                                                ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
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
                        onPressed: () => ref.invalidate(utentiAttiviProvider),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Riprova'),
                      ),
                    ],
                  ),
                ),
              ),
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
                      onPressed: () => ref.invalidate(lezioniProvider),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Riprova'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isLezioneNelPeriodo(LezioneResponse lezione) {
    final dataLezione = DateTime.tryParse(lezione.data);
    if (dataLezione == null) {
      return false;
    }

    if (_dataDa != null && dataLezione.isBefore(_inizioGiorno(_dataDa!))) {
      return false;
    }
    if (_dataA != null && dataLezione.isAfter(_fineGiorno(_dataA!))) {
      return false;
    }
    return true;
  }

  DateTime _inizioGiorno(DateTime data) =>
      DateTime(data.year, data.month, data.day);

  DateTime _fineGiorno(DateTime data) =>
      DateTime(data.year, data.month, data.day, 23, 59, 59, 999);
}
