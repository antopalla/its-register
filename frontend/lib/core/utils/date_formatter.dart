import 'package:intl/intl.dart';

/// Utilità centralizzate per la formattazione delle date.
///
/// Tutte le date visibili all'utente DEVONO usare [format] o [formatShort].
class DateFormatter {
  DateFormatter._();

  static final _dateFmt = DateFormat('dd/MM/yyyy');
  static final _dateShortFmt = DateFormat('dd/MM');
  static final _dateTimeFmt = DateFormat('dd/MM/yyyy HH:mm');

  /// Formatta una [DateTime] come `dd/MM/yyyy`.
  static String format(DateTime dt) => _dateFmt.format(dt);

  /// Formatta una [DateTime] come `dd/MM`: senza anno, per contesti compatti.
  static String formatShort(DateTime dt) => _dateShortFmt.format(dt);

  /// Formatta una stringa ISO 8601 (`yyyy-MM-dd` o `yyyy-MM-ddTHH:mm:ss`) come `dd/MM/yyyy`.
  ///
  /// Restituisce la stringa grezza se il parsing fallisce.
  static String fromIso(String iso) {
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso;
    return _dateFmt.format(dt);
  }

  /// Formatta solo la coda `MM-dd` di una data ISO come `dd/MM`: per intestazioni di tabella.
  ///
  /// Input atteso: stringa ISO completa `yyyy-MM-dd`. Output: `dd/MM`.
  static String fromIsoShort(String iso) {
    final dt = DateTime.tryParse(iso);
    if (dt == null) return iso.length >= 10 ? iso.substring(5) : iso;
    return _dateShortFmt.format(dt);
  }

  /// Formatta una [DateTime] come `dd/MM/yyyy HH:mm`.
  static String formatDateTime(DateTime dt) => _dateTimeFmt.format(dt);
}
