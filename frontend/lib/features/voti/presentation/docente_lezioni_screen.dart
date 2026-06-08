import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/voti/domain/docente_lezioni_viewmodel.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';
import 'package:frontend/shared/widgets/stato_lezione_chip.dart';

/// Schermata Lezioni DOCENTE con tabella web-compact, filtri Edizione/Modulo/date
/// e navigazione diretta alla gestione di ogni lezione.
class DocenteLezioniScreen extends ConsumerStatefulWidget {
  const DocenteLezioniScreen({super.key});

  @override
  ConsumerState<DocenteLezioniScreen> createState() =>
      _DocenteLezioniScreenState();
}

class _DocenteLezioniScreenState extends ConsumerState<DocenteLezioniScreen> {
  DateTime? _dataInizio;
  DateTime? _dataFine;

  static final _displayFmt = DateFormat('dd-MM-yyyy');

  /// Converte DateTime in stringa ISO yyyy-MM-dd per il confronto nel viewmodel.
  String? _toIso(DateTime? dt) {
    if (dt == null) return null;
    return '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final vmAsync = ref.watch(docenteLezioniViewModelProvider);

    return WebContentArea(
      child: vmAsync.when(
        data: (vm) => _buildContent(context, vm),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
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
              ShadButton(
                onPressed: () =>
                    ref.invalidate(docenteLezioniViewModelProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, DocenteLezioniState vm) {
    final notifier = ref.read(docenteLezioniViewModelProvider.notifier);

    // Edizioni uniche ricavate da tutte le lezioni
    final edizioni =
        vm.tutte
            .map((l) => (id: l.edizioneId, nome: l.edizioneNome))
            .toSet()
            .toList()
          ..sort((a, b) => a.nome.compareTo(b.nome));

    // Moduli filtrati per edizione selezionata (o tutti se nessuna selezionata)
    final moduli =
        vm.tutte
            .where(
              (l) =>
                  vm.edizioneIdFiltro == null ||
                  l.edizioneId == vm.edizioneIdFiltro,
            )
            .map((l) => (id: l.moduloId, nome: l.moduloNome))
            .toSet()
            .toList()
          ..sort((a, b) => a.nome.compareTo(b.nome));

    const headers = ['Data', 'Orario', 'Modulo', 'Argomento', 'Stato', ''];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Riga intestazione
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Text(
                'Le Mie Lezioni',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Spacer(),
              ShadButton.outline(
                onPressed: () => notifier.toggleMostraTutto(),
                child: Text(
                  vm.mostraTutto ? 'Finestra mobile' : 'Mostra tutto',
                ),
              ),
            ],
          ),
        ),

        // Barra dei filtri
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              // Filtro edizione
              SizedBox(
                width: 200,
                child: ShadSelect<int?>(
                  placeholder: const Text('Tutte le edizioni'),
                  initialValue: vm.edizioneIdFiltro,
                  selectedOptionBuilder: (context, value) => value == null
                      ? const Text('Tutte le edizioni')
                      : Text(
                          edizioni
                              .firstWhere(
                                (e) => e.id == value,
                                orElse: () => (id: value, nome: '$value'),
                              )
                              .nome,
                        ),
                  options: [
                    const ShadOption<int?>(
                      value: null,
                      child: Text('Tutte le edizioni'),
                    ),
                    ...edizioni.map(
                      (e) => ShadOption<int?>(value: e.id, child: Text(e.nome)),
                    ),
                  ],
                  onChanged: (val) => notifier.impostaFiltro(
                    edizioneId: val,
                    moduloId: null,
                    dataInizio: vm.dataInizioFiltro,
                    dataFine: vm.dataFineFiltro,
                  ),
                ),
              ),

              // Filtro modulo
              SizedBox(
                width: 200,
                child: ShadSelect<int?>(
                  placeholder: const Text('Tutti i moduli'),
                  initialValue: vm.moduloIdFiltro,
                  selectedOptionBuilder: (context, value) => value == null
                      ? const Text('Tutti i moduli')
                      : Text(
                          moduli
                              .firstWhere(
                                (m) => m.id == value,
                                orElse: () => (id: value, nome: '$value'),
                              )
                              .nome,
                        ),
                  options: [
                    const ShadOption<int?>(
                      value: null,
                      child: Text('Tutti i moduli'),
                    ),
                    ...moduli.map(
                      (m) => ShadOption<int?>(value: m.id, child: Text(m.nome)),
                    ),
                  ],
                  onChanged: (val) => notifier.impostaFiltro(
                    edizioneId: vm.edizioneIdFiltro,
                    moduloId: val,
                    dataInizio: vm.dataInizioFiltro,
                    dataFine: vm.dataFineFiltro,
                  ),
                ),
              ),

              // Data inizio: DatePicker con formato DD-MM-YYYY
              SizedBox(
                width: 180,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _dataInizio ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setState(() => _dataInizio = picked);
                        notifier.impostaFiltro(
                          edizioneId: vm.edizioneIdFiltro,
                          moduloId: vm.moduloIdFiltro,
                          dataInizio: _toIso(picked),
                          dataFine: vm.dataFineFiltro,
                        );
                      }
                    },
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Da',
                        isDense: true,
                        border: const OutlineInputBorder(),
                        suffixIcon: _dataInizio != null
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 16),
                                onPressed: () {
                                  setState(() => _dataInizio = null);
                                  notifier.impostaFiltro(
                                    edizioneId: vm.edizioneIdFiltro,
                                    moduloId: vm.moduloIdFiltro,
                                    dataInizio: null,
                                    dataFine: vm.dataFineFiltro,
                                  );
                                },
                              )
                            : const Icon(Icons.calendar_today, size: 16),
                      ),
                      child: Text(
                        _dataInizio != null
                            ? _displayFmt.format(_dataInizio!)
                            : '',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ),
              ),

              // Data fine: DatePicker con formato DD-MM-YYYY
              SizedBox(
                width: 180,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _dataFine ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setState(() => _dataFine = picked);
                        notifier.impostaFiltro(
                          edizioneId: vm.edizioneIdFiltro,
                          moduloId: vm.moduloIdFiltro,
                          dataInizio: vm.dataInizioFiltro,
                          dataFine: _toIso(picked),
                        );
                      }
                    },
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'A',
                        isDense: true,
                        border: const OutlineInputBorder(),
                        suffixIcon: _dataFine != null
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 16),
                                onPressed: () {
                                  setState(() => _dataFine = null);
                                  notifier.impostaFiltro(
                                    edizioneId: vm.edizioneIdFiltro,
                                    moduloId: vm.moduloIdFiltro,
                                    dataInizio: vm.dataInizioFiltro,
                                    dataFine: null,
                                  );
                                },
                              )
                            : const Icon(Icons.calendar_today, size: 16),
                      ),
                      child: Text(
                        _dataFine != null
                            ? _displayFmt.format(_dataFine!)
                            : '',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Tabella o stato vuoto
        if (vm.filtrate.isEmpty)
          const Expanded(child: Center(child: Text('Nessuna lezione trovata')))
        else
          Expanded(
            child: _LezioniTable(lezioni: vm.filtrate, headers: headers),
          ),
      ],
    );
  }
}

class _LezioniTable extends StatelessWidget {
  const _LezioniTable({required this.lezioni, required this.headers});

  final List<LezioneResponse> lezioni;
  final List<String> headers;

  String _formatData(String isoDate) => DateFormatter.fromIso(isoDate);

  String _formatOrario24h(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final headerStyle = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold);
    final divider = BorderSide(
      color: Theme.of(context).dividerColor,
      width: 0.5,
    );
    const cellPadding = EdgeInsets.symmetric(horizontal: 8, vertical: 10);

    Widget textCell(
      String text, {
      TextStyle? style,
      Alignment alignment = Alignment.centerLeft,
    }) {
      return Container(
        padding: cellPadding,
        alignment: alignment,
        child: Text(text, style: style, overflow: TextOverflow.ellipsis),
      );
    }

    Widget widgetCell(
      Widget child, {
      Alignment alignment = Alignment.centerLeft,
    }) {
      return Container(
        padding: cellPadding,
        alignment: alignment,
        child: child,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        final dataWidth = totalWidth * 0.12;
        final orarioWidth = totalWidth * 0.12;
        final moduloWidth = totalWidth * 0.18;
        final argomentoWidth = totalWidth * 0.28;
        final statoWidth = totalWidth * 0.16;
        final azioneWidth = totalWidth * 0.14;

        final columnWidths = <int, TableColumnWidth>{
          0: FixedColumnWidth(dataWidth),
          1: FixedColumnWidth(orarioWidth),
          2: FixedColumnWidth(moduloWidth),
          3: FixedColumnWidth(argomentoWidth),
          4: FixedColumnWidth(statoWidth),
          5: FixedColumnWidth(azioneWidth),
        };

        final rows = <TableRow>[
          TableRow(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            children: headers
                .map((header) => textCell(header, style: headerStyle))
                .toList(),
          ),
          ...lezioni.map((lezione) {
            final orario =
                '${_formatOrario24h(lezione.orarioInizio)}–${_formatOrario24h(lezione.orarioFine)}';
            final argomento = lezione.argomento.isEmpty
                ? '—'
                : lezione.argomento;

            return TableRow(
              children: [
                textCell(_formatData(lezione.data)),
                textCell(orario),
                textCell(lezione.moduloNome),
                textCell(argomento),
                widgetCell(
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: StatoLezioneChip(
                      stato: StatoLezione.fromString(lezione.stato),
                    ),
                  ),
                ),
                widgetCell(
                  SizedBox(
                    width: double.infinity,
                    child: ShadButton.outline(
                      onPressed: () => context.push(
                        RouteConstants.docenteGestioneLezione(lezione.id),
                      ),
                      child: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text('Gestisci'),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ];

        return ListView(
          children: [
            Table(
              border: TableBorder(
                top: divider,
                bottom: divider,
                left: divider,
                right: divider,
                horizontalInside: divider,
                verticalInside: divider,
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: columnWidths,
              children: rows,
            ),
          ],
        );
      },
    );
  }
}
