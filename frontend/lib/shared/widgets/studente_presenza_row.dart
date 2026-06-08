import 'package:flutter/material.dart';
import 'package:frontend/shared/models/enums/tipo_assenza.dart';
import 'package:frontend/shared/models/request/assenza_request.dart';
import 'package:frontend/shared/widgets/date_time_picker_field.dart';

/// Riga studente con toggle presenza e form assenza espandibile.
///
/// Logica invertita: checkbox selezionato = presente.
/// Deselezionare il checkbox espande il form con:
/// - dropdown [TipoAssenza]
/// - orarioInizio / orarioFine ([TimePickerField]): visibili per RITARDO e USCITA_ANT
/// - campo note libero
/// - riepilogo ore in tempo reale
///
/// La callback [onAssenzaCambiata] viene chiamata con [AssenzaRequest] non-null
/// se lo studente è assente, null se è presente.
class StudentePresenzaRow extends StatefulWidget {
  const StudentePresenzaRow({
    super.key,
    required this.studenteId,
    required this.nomeCompleto,
    this.assenzaIniziale,
    this.enabled = true,
    required this.onAssenzaCambiata,
  });

  final int studenteId;
  final String nomeCompleto;
  final AssenzaRequest? assenzaIniziale;
  final bool enabled;
  final ValueChanged<AssenzaRequest?> onAssenzaCambiata;

  @override
  State<StudentePresenzaRow> createState() => _StudentePresenzaRowState();
}

class _StudentePresenzaRowState extends State<StudentePresenzaRow> {
  late bool _presente;
  TipoAssenza _tipoAssenza = TipoAssenza.assenza;
  String? _orarioInizioStr;
  String? _orarioFineStr;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _presente = widget.assenzaIniziale == null;
    if (widget.assenzaIniziale != null) {
      _tipoAssenza = widget.assenzaIniziale!.tipo;
      _orarioInizioStr = _timeOfDayToStr(widget.assenzaIniziale!.orarioInizio);
      _orarioFineStr = _timeOfDayToStr(widget.assenzaIniziale!.orarioFine);
      _noteController.text = widget.assenzaIniziale!.note ?? '';
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  static String? _timeOfDayToStr(TimeOfDay? t) {
    if (t == null) return null;
    return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
  }

  static TimeOfDay? _strToTimeOfDay(String? s) {
    if (s == null) return null;
    final parts = s.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  void _onTogglePresenza(bool? value) {
    setState(() {
      _presente = value ?? true;
    });
    if (_presente) {
      widget.onAssenzaCambiata(null);
    } else {
      _notificaAssenza();
    }
  }

  void _notificaAssenza() {
    widget.onAssenzaCambiata(
      AssenzaRequest(
        studenteId: widget.studenteId,
        tipo: _tipoAssenza,
        orarioInizio: _strToTimeOfDay(_orarioInizioStr),
        orarioFine: _strToTimeOfDay(_orarioFineStr),
        note: _noteController.text.isEmpty ? null : _noteController.text,
      ),
    );
  }

  bool get _mostraOrari =>
      _tipoAssenza == TipoAssenza.ritardo ||
      _tipoAssenza == TipoAssenza.uscitaAnt;

  String _etichettaTipo(TipoAssenza tipo) {
    switch (tipo) {
      case TipoAssenza.assenza:
        return 'Assenza intera';
      case TipoAssenza.ritardo:
        return 'Ritardo';
      case TipoAssenza.uscitaAnt:
        return 'Uscita anticipata';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CheckboxListTile(
          title: Text(widget.nomeCompleto),
          subtitle: _presente ? null : const Text('Assente'),
          value: _presente,
          onChanged: widget.enabled ? _onTogglePresenza : null,
          controlAffinity: ListTileControlAffinity.leading,
          secondary: !_presente
              ? Semantics(
                  label: 'Tipo assenza: ${_etichettaTipo(_tipoAssenza)}',
                  child: DropdownButton<TipoAssenza>(
                    value: _tipoAssenza,
                    underline: const SizedBox.shrink(),
                    isDense: true,
                    items: TipoAssenza.values
                        .map(
                          (t) => DropdownMenuItem(
                            value: t,
                            child: Text(
                              _etichettaTipo(t),
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: widget.enabled
                        ? (val) {
                            if (val != null) {
                              setState(() => _tipoAssenza = val);
                              _notificaAssenza();
                            }
                          }
                        : null,
                  ),
                )
              : null,
        ),
        if (!_presente) ...[
          if (_mostraOrari)
            Padding(
              padding: const EdgeInsets.only(left: 56, right: 16, bottom: 4),
              child: Row(
                children: [
                  Expanded(
                    child: TimePickerField(
                      label: 'Inizio',
                      value: _orarioInizioStr,
                      enabled: widget.enabled,
                      onChanged: (s) {
                        setState(() => _orarioInizioStr = s);
                        _notificaAssenza();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TimePickerField(
                      label: 'Fine',
                      value: _orarioFineStr,
                      enabled: widget.enabled,
                      filterAfter: _orarioInizioStr,
                      onChanged: (s) {
                        setState(() => _orarioFineStr = s);
                        _notificaAssenza();
                      },
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(left: 56, right: 16, bottom: 8),
            child: TextField(
              controller: _noteController,
              decoration: const InputDecoration(
                hintText: 'Note (opzionale)',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              enabled: widget.enabled,
              onChanged: widget.enabled ? (_) => _notificaAssenza() : null,
              maxLines: 1,
            ),
          ),
        ],
        const Divider(height: 1),
      ],
    );
  }
}
