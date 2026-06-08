import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';

/// Modalità di utilizzo del calendario.
enum ModalitaCalendario {
  /// Admin: può pianificare nuove lezioni.
  admin,

  /// Tutor: può firmare le lezioni.
  tutor,

  /// Studente: sola lettura.
  studente,
}

/// Widget calendario mensile basato su [TableCalendar].
///
/// Mostra chip colorati per ogni lezione pianificata nel giorno.
/// Il tap su un giorno invoca [onGiornoSelezionato] con la lista delle lezioni.
class CalendarioMensile extends StatefulWidget {
  const CalendarioMensile({
    super.key,
    required this.lezioni,
    this.modalita = ModalitaCalendario.studente,
    this.onGiornoSelezionato,
    this.onAggiungiLezione,
  });

  final List<LezioneResponse> lezioni;
  final ModalitaCalendario modalita;
  final ValueChanged<List<LezioneResponse>>? onGiornoSelezionato;

  /// Callback per aggiunta lezione (solo modalita admin).
  final ValueChanged<DateTime>? onAggiungiLezione;

  @override
  State<CalendarioMensile> createState() => _CalendarioMensileState();
}

class _CalendarioMensileState extends State<CalendarioMensile> {
  DateTime _focuseday = DateTime.now();
  DateTime? _selectedDay;

  Map<DateTime, List<LezioneResponse>> _buildEventMap() {
    final map = <DateTime, List<LezioneResponse>>{};
    for (final l in widget.lezioni) {
      final data = _parseData(l.data);
      final key = DateTime(data.year, data.month, data.day);
      map.putIfAbsent(key, () => []).add(l);
    }
    return map;
  }

  DateTime _parseData(String dataIso) {
    final parts = dataIso.split('-');
    if (parts.length == 3) {
      return DateTime(
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
    }
    return DateTime.now();
  }

  List<LezioneResponse> _getLezioniDelGiorno(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return _buildEventMap()[key] ?? [];
  }

  Color _coloreLezione(StatoLezione stato) {
    switch (stato) {
      case StatoLezione.pianificata:
        return Colors.grey.shade400;
      case StatoLezione.inCorso:
        return Colors.amber.shade600;
      case StatoLezione.completata:
        return Colors.green.shade600;
    }
  }

  StatoLezione _parseStato(String stato) {
    return StatoLezione.fromString(stato);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TableCalendar<LezioneResponse>(
          locale: 'it_IT',
          firstDay: DateTime(2020),
          lastDay: DateTime(2030),
          focusedDay: _focuseday,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          eventLoader: _getLezioniDelGiorno,
          calendarFormat: CalendarFormat.month,
          availableCalendarFormats: const {CalendarFormat.month: 'Mese'},
          headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
          ),
          calendarBuilders: CalendarBuilders(
            markerBuilder: (context, date, events) {
              if (events.isEmpty) return const SizedBox.shrink();
              return Wrap(
                spacing: 2,
                children: events.take(3).map((lezione) {
                  final stato = _parseStato(lezione.stato);
                  return Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _coloreLezione(stato),
                    ),
                  );
                }).toList(),
              );
            },
          ),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focuseday = focusedDay;
            });
            widget.onGiornoSelezionato?.call(_getLezioniDelGiorno(selectedDay));
          },
          onPageChanged: (focusedDay) {
            setState(() => _focuseday = focusedDay);
          },
        ),
        if (widget.modalita == ModalitaCalendario.admin &&
            _selectedDay != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: ElevatedButton.icon(
              onPressed: () =>
                  widget.onAggiungiLezione?.call(_selectedDay!),
              icon: const Icon(Icons.add),
              label: const Text('Aggiungi lezione'),
            ),
          ),
      ],
    );
  }
}
