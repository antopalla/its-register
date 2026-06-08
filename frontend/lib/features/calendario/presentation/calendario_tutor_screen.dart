import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/edizioni_provider.dart';
import 'package:frontend/features/admin/domain/moduli_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';
import 'package:frontend/shared/models/request/lezione_request.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/calendario_mensile.dart';
import 'package:frontend/shared/widgets/date_time_picker_field.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/shared/widgets/stato_lezione_chip.dart';

/// Provider per i moduli filtrati per edizione (solo TUTOR).
/// Chiamato con l'edizioneId selezionata nel form.
final moduliEdizioneProvider = FutureProvider.family<List<ModuloResponse>, int>(
  (ref, edizioneId) async {
    final repo = ref.watch(edizioneRepositoryProvider);
    return repo.ottieniModuli(edizioneId);
  },
);

/// Calendario lezioni per ROLE_TUTOR (e ADMIN).
///
/// CalendarioMensile con transizioni stato dal calendario.
/// FAB per pianificare nuove lezioni con DatePicker/TimePicker.
class CalendarioTutorScreen extends ConsumerStatefulWidget {
  const CalendarioTutorScreen({super.key});

  @override
  ConsumerState<CalendarioTutorScreen> createState() =>
      _CalendarioTutorScreenState();
}

class _CalendarioTutorScreenState extends ConsumerState<CalendarioTutorScreen> {
  List<LezioneResponse> _lezioniGiornoSelezionato = [];

  StatoLezione _parseStato(LezioneResponse l) =>
      StatoLezione.fromString(l.stato);

  void _apriDocumentiLezione(int lezioneId) {
    context.go('${RouteConstants.tutorDocumenti}?lezioneId=$lezioneId');
  }

  void _apriFormNuovaLezione(BuildContext context) {
    showShadSheet<void>(
      context: context,
      side: ShadSheetSide.right,
      builder: (context) => const ShadSheet(
        title: Text('Nuova lezione'),
        description: Text('Compila i campi e premi Crea lezione'),
        child: _NuovaLezioneForm(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lezioniAsync = ref.watch(lezioniProvider);
    final edizioniAsync = ref.watch(edizioniProvider);
    final edizioneSelezionata = ref.watch(edizioneCalendarioProvider);
    final ruolo = ref.watch(authStateProvider).ruolo;

    // Auto-seleziona prima edizione quando edizioniProvider si risolve.
    // edizioneCalendarioProvider si resetta a null automaticamente ad ogni
    // cambio utente (vedi EdizioneCalendarioNotifier), quindi questo
    // listener selezionerà sempre la prima edizione corretta dopo login.
    ref.listen(edizioniProvider, (prev, next) {
      next.whenData((edizioni) {
        if (edizioni.isNotEmpty &&
            ref.read(edizioneCalendarioProvider) == null) {
          ref.read(edizioneCalendarioProvider.notifier).impostaEdizione(edizioni.first.id);
        }
      });
    });

    // Caso: edizioniProvider già risolto al primo build (es. admin viewmodel
    // l'ha pre-caricato). ref.listen non scatta sulla stato corrente,
    // quindi selezioniamo subito se edizioneSelezionata è ancora null.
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
      child: Stack(
        children: [
          Column(
            children: [
              // Dropdown selezione edizione
              edizioniAsync.when(
                data: (edizioni) => edizioni.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: ShadSelect<int?>(
                          placeholder: const Text('Edizione'),
                          initialValue: edizioneSelezionata,
                          selectedOptionBuilder: (context, value) =>
                              value == null
                              ? const Text('Edizione')
                              : Text(
                                  edizioni
                                      .firstWhere(
                                        (e) => e.id == value,
                                        orElse: () => edizioni.first,
                                      )
                                      .nome,
                                ),
                          options: edizioni
                              .map(
                                (e) => ShadOption<int?>(
                                  value: e.id,
                                  child: Text(e.nome),
                                ),
                              )
                              .toList(),
                          onChanged: (v) =>
                              ref
                                      .read(edizioneCalendarioProvider.notifier)
                                      .impostaEdizione(v),
                        ),
                      ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => TextButton.icon(
                  onPressed: () => ref.invalidate(edizioniProvider),
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('Ricarica edizioni'),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: lezioniAsync.when(
                  data: (lezioni) => Column(
                    children: [
                      CalendarioMensile(
                        lezioni: lezioni,
                        modalita: ModalitaCalendario.tutor,
                        onGiornoSelezionato: (list) {
                          setState(() => _lezioniGiornoSelezionato = list);
                        },
                      ),
                      if (_lezioniGiornoSelezionato.isNotEmpty) ...[
                        const Divider(),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _lezioniGiornoSelezionato.length,
                            itemBuilder: (ctx, i) {
                              final l = _lezioniGiornoSelezionato[i];
                              final stato = _parseStato(l);
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ListTile(
                                    title: Text(l.argomento),
                                    subtitle: Text(l.moduloNome),
                                    trailing: StatoLezioneChip(stato: stato),
                                  ),
                                  if (stato == StatoLezione.pianificata ||
                                      stato == StatoLezione.inCorso ||
                                      stato == StatoLezione.completata)
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        8,
                                        0,
                                        8,
                                        4,
                                      ),
                                      child: OverflowBar(
                                        alignment: MainAxisAlignment.end,
                                        children: [
                                          if (ruolo != 'ADMIN')
                                            TextButton.icon(
                                              onPressed: () =>
                                                  _apriDocumentiLezione(l.id),
                                              icon: const Icon(
                                                Icons.upload_file,
                                                size: 16,
                                              ),
                                              label: const Text(
                                                'Carica documenti',
                                              ),
                                            ),
                                          if (stato == StatoLezione.pianificata && ruolo != 'ADMIN')
                                            TextButton.icon(
                                              onPressed: () async {
                                                try {
                                                  await ref
                                                      .read(
                                                        lezioniProvider
                                                            .notifier,
                                                      )
                                                      .avvia(l.id);
                                                  setState(() {
                                                    final updated = ref
                                                        .read(lezioniProvider)
                                                        .valueOrNull;
                                                    if (updated != null) {
                                                      _lezioniGiornoSelezionato =
                                                          updated
                                                              .where(
                                                                (
                                                                  x,
                                                                ) => _lezioniGiornoSelezionato
                                                                    .any(
                                                                      (g) =>
                                                                          g.id ==
                                                                          x.id,
                                                                    ),
                                                              )
                                                              .toList();
                                                    }
                                                  });
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    AppSnackbar.showError(
                                                      context,
                                                      e,
                                                    );
                                                  }
                                                }
                                              },
                                              icon: const Icon(
                                                Icons.play_arrow,
                                                size: 16,
                                              ),
                                              label: const Text(
                                                'Avvia lezione',
                                              ),
                                            ),
                                          if (stato == StatoLezione.inCorso &&
                                              ruolo != 'ADMIN')
                                            TextButton.icon(
                                              onPressed: () => context.go(
                                                '/tutor/lezione/${l.id}/firma',
                                              ),
                                              icon: const Icon(
                                                Icons.draw,
                                                size: 16,
                                              ),
                                              label: const Text(
                                                'Firma e completa',
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  const Divider(height: 1),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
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
                              color: Theme.of(context).colorScheme.error,
                            ),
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
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: () => _apriFormNuovaLezione(context),
              tooltip: 'Nuova lezione',
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom sheet per la creazione di una nuova lezione.
///
/// Campi con picker dedicati:
/// - Edizione: dropdown
/// - Modulo: dropdown
/// - Data: DatePickerField
/// - Orario inizio / fine: TimePickerField
/// - Argomento: TextFormField
class _NuovaLezioneForm extends ConsumerStatefulWidget {
  const _NuovaLezioneForm();

  @override
  ConsumerState<_NuovaLezioneForm> createState() => _NuovaLezioneFormState();
}

class _NuovaLezioneFormState extends ConsumerState<_NuovaLezioneForm> {
  final _formKey = GlobalKey<FormState>();
  final _argomentoCtrl = TextEditingController();

  int? _edizioneId;
  int? _moduloId;
  DateTime? _data;
  String? _orarioInizio;
  String? _orarioFine;
  bool _loading = false;
  int? _oreRimanenti;

  @override
  void dispose() {
    _argomentoCtrl.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    if (!_formKey.currentState!.validate()) return;
    if (_data == null || _orarioInizio == null || _orarioFine == null) {
      AppSnackbar.showWarning(context, 'Compila data e orari');
      return;
    }

    setState(() => _loading = true);
    try {
      final request = LezioneRequest(
        edizioneId: _edizioneId!,
        moduloId: _moduloId!,
        data: DateFormat('yyyy-MM-dd').format(_data!),
        orarioInizio: _orarioInizio!,
        orarioFine: _orarioFine!,
        argomento: _argomentoCtrl.text.trim(),
      );

      await ref.read(lezioniProvider.notifier).crea(request);
      if (mounted) {
        Navigator.of(context).pop();
        AppSnackbar.showSuccess(context, 'Lezione creata');
      }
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
    final edizioniAsync = ref.watch(edizioniProvider);
    final ruolo = ref.watch(authStateProvider).ruolo;

    // Scegli il provider moduli in base al ruolo:
    // ADMIN: tutti i moduli (moduliProvider)
    // TUTOR: soli moduli dell'edizione selezionata (moduliEdizioneProvider)
    final moduliAsync = ruolo == 'ADMIN'
        ? ref.watch(moduliProvider)
        : (_edizioneId != null
              ? ref.watch(moduliEdizioneProvider(_edizioneId!))
              // ignore: prefer_const_constructors
              : AsyncData<List<ModuloResponse>>(const []));

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Nuova lezione',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              // Edizione
              edizioniAsync.when(
                data: (edizioni) => ShadSelect<int?>(
                  placeholder: const Text('Edizione *'),
                  initialValue: _edizioneId,
                  selectedOptionBuilder: (context, value) => value == null
                      ? const Text('Edizione *')
                      : Text(
                          edizioni
                              .firstWhere(
                                (e) => e.id == value,
                                orElse: () => edizioni.first,
                              )
                              .nome,
                        ),
                  options: edizioni
                      .map(
                        (e) =>
                            ShadOption<int?>(value: e.id, child: Text(e.nome)),
                      )
                      .toList(),
                  onChanged: (v) {
                    setState(() {
                      _edizioneId = v;
                      _moduloId = null; // reset modulo al cambio edizione
                      _oreRimanenti = null;
                    });
                    // Invalida provider moduli edizione al cambio
                    if (v != null && ruolo != 'ADMIN') {
                      ref.invalidate(moduliEdizioneProvider(v));
                    }
                  },
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Errore caricamento edizioni'),
              ),
              const SizedBox(height: 12),

              // Modulo (filtrato per TUTOR, tutti per ADMIN)
              moduliAsync.when(
                data: (moduli) {
                  // Calcola minuti usati per modulo dalle lezioni già caricate
                  final lezioniCaricate =
                      ref.watch(lezioniProvider).valueOrNull ??
                      <LezioneResponse>[];
                  final minutiUsatiPerModulo = <int, int>{};
                  for (final l in lezioniCaricate) {
                    final minInizio =
                        l.orarioInizio.hour * 60 + l.orarioInizio.minute;
                    final minFine =
                        l.orarioFine.hour * 60 + l.orarioFine.minute;
                    final minLezione = minFine - minInizio;
                    if (minLezione > 0) {
                      minutiUsatiPerModulo[l.moduloId] =
                          (minutiUsatiPerModulo[l.moduloId] ?? 0) + minLezione;
                    }
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ShadSelect<int?>(
                        placeholder: const Text('Modulo *'),
                        initialValue: _moduloId,
                        selectedOptionBuilder: (context, value) {
                          if (value == null) return const Text('Modulo *');
                          final m = moduli.firstWhere(
                            (m) => m.id == value,
                            orElse: () => moduli.first,
                          );
                          final oreUsate =
                              (minutiUsatiPerModulo[m.id] ?? 0) ~/ 60;
                          final oreRim = m.oreTotali - oreUsate;
                          return Text(
                            '${m.nome} (${m.oreTotali}h — ${oreRim}h rim.)',
                          );
                        },
                        options: moduli.map((m) {
                          final oreUsate =
                              (minutiUsatiPerModulo[m.id] ?? 0) ~/ 60;
                          final oreRim = m.oreTotali - oreUsate;
                          return ShadOption<int?>(
                            value: m.id,
                            child: Text(
                              '${m.nome} (${m.oreTotali}h — ${oreRim}h rim.)',
                            ),
                          );
                        }).toList(),
                        onChanged: (v) {
                          setState(() {
                            _moduloId = v;
                            if (v != null && moduli.isNotEmpty) {
                              final m = moduli.firstWhere(
                                (m) => m.id == v,
                                orElse: () => moduli.first,
                              );
                              final oreUsate =
                                  (minutiUsatiPerModulo[m.id] ?? 0) ~/ 60;
                              _oreRimanenti = m.oreTotali - oreUsate;
                            } else {
                              _oreRimanenti = null;
                            }
                          });
                        },
                      ),
                      if (_oreRimanenti != null && _oreRimanenti! <= 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 6, bottom: 2),
                          child: Text(
                            'Attenzione: modulo senza ore rimanenti',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  );
                },
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => const Text('Errore caricamento moduli'),
              ),
              const SizedBox(height: 12),

              // Data
              DatePickerField(
                label: 'Data lezione *',
                value: _data,
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
                validator: (v) => v == null ? 'Seleziona data' : null,
                onChanged: (d) => setState(() => _data = d),
              ),
              const SizedBox(height: 12),

              // Orari
              Row(
                children: [
                  Expanded(
                    child: TimePickerField(
                      label: 'Inizio *',
                      value: _orarioInizio,
                      validator: (v) => v == null ? 'Obbligatorio' : null,
                      onChanged: (t) {
                        setState(() {
                          _orarioInizio = t;
                          // Reset fine se non è più strettamente dopo inizio
                          if (_orarioFine != null &&
                              t != null &&
                              _orarioFine!.compareTo(t) <= 0) {
                            _orarioFine = null;
                          }
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TimePickerField(
                      label: 'Fine *',
                      value: _orarioFine,
                      filterAfter: _orarioInizio,
                      validator: (v) => v == null ? 'Obbligatorio' : null,
                      onChanged: (t) => setState(() => _orarioFine = t),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Argomento
              ShadInput(
                controller: _argomentoCtrl,
                placeholder: const Text('Argomento *'),
              ),
              const SizedBox(height: 16),

              ShadButton(
                onPressed: _loading ? null : _salva,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Crea lezione'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
