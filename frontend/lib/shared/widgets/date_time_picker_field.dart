import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Campo testuale read-only che apre un DatePicker Material al tap.
///
/// Uso:
/// ```dart
/// DatePickerField(
///   label: 'Data lezione *',
///   value: _data,
///   onChanged: (d) => setState(() => _data = d),
///   firstDate: DateTime(2020),
///   lastDate: DateTime(2030),
/// )
/// ```
class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.firstDate,
    this.lastDate,
    this.validator,
    this.enabled = true,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? Function(DateTime?)? validator;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final displayText =
        value != null ? DateFormat('dd/MM/yyyy').format(value!) : '';

    return FormField<DateTime>(
      initialValue: value,
      validator: validator,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: enabled
                     ? () async {
                        final effectiveFirst = firstDate ?? DateTime(2000);
                        final effectiveLast = lastDate ?? DateTime(2100);
                        // Limita la data iniziale all'intervallo firstDate-lastDate.
                        DateTime effectiveInitial = value ?? DateTime.now();
                        if (effectiveInitial.isBefore(effectiveFirst)) {
                          effectiveInitial = effectiveFirst;
                        } else if (effectiveInitial.isAfter(effectiveLast)) {
                          effectiveInitial = effectiveLast;
                        }
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: effectiveInitial,
                          firstDate: effectiveFirst,
                          lastDate: effectiveLast,
                        );
                        if (picked != null) {
                          state.didChange(picked);
                          onChanged(picked);
                        }
                      }
                    : null,
                child: InputDecorator(
                decoration: InputDecoration(
                  labelText: label,
                  border: const OutlineInputBorder(),
                  errorText: state.errorText,
                  suffixIcon: const Icon(Icons.calendar_today, size: 18),
                  enabled: enabled,
                ),
                child: Text(
                  displayText,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: enabled
                            ? null
                            : Theme.of(context).disabledColor,
                      ),
                ),
              ),
            ),
          ),
          ],
        );
      },
    );
  }
}

/// Dropdown per la selezione dell'orario tramite `ShadSelect<String>`.
///
/// Mostra 57 slot da 07:00 a 21:00 con passo di 15 minuti.
/// Il parametro [filterAfter] consente di filtrare gli slot mostrando solo
/// quelli strettamente successivi al valore fornito (confronto lessicografico
/// sulle stringhe HH:mm). Utile per il picker dell'orario fine, che deve
/// escludere slot ≤ orarioInizio.
///
/// Uso:
/// ```dart
/// TimePickerField(
///   label: 'Orario inizio *',
///   value: _orarioInizio,
///   onChanged: (s) => setState(() => _orarioInizio = s),
///   validator: (s) => s == null ? 'Campo obbligatorio' : null,
/// )
/// // Con filterAfter per l'orario fine:
/// TimePickerField(
///   label: 'Orario fine *',
///   value: _orarioFine,
///   onChanged: (s) => setState(() => _orarioFine = s),
///   filterAfter: _orarioInizio,
/// )
/// ```
class TimePickerField extends StatelessWidget {
  const TimePickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.validator,
    this.enabled = true,
    this.filterAfter,
  });

  final String label;

  /// Valore attualmente selezionato in formato HH:mm, o null se non selezionato.
  final String? value;

  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;
  final bool enabled;

  /// Quando non nullo, mostra solo gli slot strettamente successivi a questo
  /// valore (confronto lessicografico). Formato atteso: HH:mm.
  final String? filterAfter;

  /// Tutti gli slot disponibili: 07:00-21:00 con passo 15 minuti (57 slot).
  static final List<String> _allSlots = _generateSlots();

  static List<String> _generateSlots() {
    final slots = <String>[];
    for (var h = 7; h <= 21; h++) {
      for (final m in [0, 15, 30, 45]) {
        if (h == 21 && m > 0) break;
        slots.add(
          '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}',
        );
      }
    }
    return slots;
  }

  @override
  Widget build(BuildContext context) {
    final slots = filterAfter != null
        ? _allSlots.where((s) => s.compareTo(filterAfter!) > 0).toList()
        : _allSlots;

    return FormField<String>(
      initialValue: value,
      validator: validator,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShadSelect<String>(
              placeholder: Text(label),
              initialValue: value,
              enabled: enabled,
              selectedOptionBuilder: (context, val) => Text(val),
              options: slots
                  .map(
                    (s) => ShadOption<String>(value: s, child: Text(s)),
                  )
                  .toList(),
              onChanged: enabled
                  ? (val) {
                      state.didChange(val);
                      onChanged(val);
                    }
                  : null,
            ),
            if (state.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  state.errorText!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
