import 'package:flutter/material.dart';

/// Dialog generica di conferma per azioni distruttive o irreversibili.
///
/// Restituisce [true] se l'utente conferma, [false] o [null] se annulla.
///
/// Esempio d'uso:
/// ```dart
/// final confermato = await showDialog<bool>(
///   context: context,
///   builder: (_) => const ConfirmDialog(
///     titolo: 'Elimina utente',
///     messaggio: 'Questa azione disattivera l\'utente. Continuare?',
///     coloreConferma: Colors.red,
///   ),
/// );
/// ```
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.titolo,
    required this.messaggio,
    this.labelConferma = 'Conferma',
    this.labelAnnulla = 'Annulla',
    this.coloreConferma,
  });

  final String titolo;
  final String messaggio;
  final String labelConferma;
  final String labelAnnulla;

  /// Colore del bottone di conferma. Se null usa il colore primario del tema.
  final Color? coloreConferma;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final coloreBtnConferma = coloreConferma ?? theme.colorScheme.primary;

    return AlertDialog(
      title: Text(titolo),
      content: Text(messaggio),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(labelAnnulla),
        ),
        Semantics(
          label: '$labelConferma - azione di conferma',
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: coloreBtnConferma,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(labelConferma),
          ),
        ),
      ],
    );
  }
}
