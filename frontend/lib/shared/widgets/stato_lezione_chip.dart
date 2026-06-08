import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/shared/models/enums/stato_lezione.dart';

/// Badge colorato che rappresenta lo stato di una lezione.
///
/// Usa [ShadBadge] come wrapper e i colori semantici AppTheme:
/// - [StatoLezione.pianificata]: [AppTheme.statoPianificata] (grigio)
/// - [StatoLezione.inCorso]: [AppTheme.statoInCorso] (giallo/ambra)
/// - [StatoLezione.completata]: [AppTheme.statoCompletata] (verde)
///
/// Mostra le azioni permesse dallo stato corrente (onAvvia, onFirma, onModifica).
class StatoLezioneChip extends StatelessWidget {
  const StatoLezioneChip({
    super.key,
    required this.stato,
    this.onAvvia,
    this.onFirma,
    this.onModifica,
  });

  final StatoLezione stato;

  /// Callback "Avvia lezione": visibile solo quando [stato] == PIANIFICATA.
  final VoidCallback? onAvvia;

  /// Callback "Firma e completa": visibile solo quando [stato] == IN_CORSO.
  final VoidCallback? onFirma;

  /// Callback "Modifica": visibile solo quando [stato] == PIANIFICATA.
  final VoidCallback? onModifica;

  /// Restituisce il colore semantico AppTheme per [stato].
  Color get _colore {
    switch (stato) {
      case StatoLezione.pianificata:
        return AppTheme.statoPianificata;
      case StatoLezione.inCorso:
        return AppTheme.statoInCorso;
      case StatoLezione.completata:
        return AppTheme.statoCompletata;
    }
  }

  /// Restituisce l'etichetta leggibile per [stato].
  String get _etichetta {
    switch (stato) {
      case StatoLezione.pianificata:
        return 'Pianificata';
      case StatoLezione.inCorso:
        return 'In corso';
      case StatoLezione.completata:
        return 'Completata';
    }
  }

  /// Icona opzionale per lo stato (lucchetto solo su COMPLETATA).
  IconData? get _icona {
    if (stato == StatoLezione.completata) return Icons.lock_outline;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: 'Stato lezione: $_etichetta',
          child: ShadBadge(
            backgroundColor: _colore,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_icona != null) ...[
                  Icon(_icona, size: 12, color: Colors.white),
                  const SizedBox(width: 4),
                ],
                Text(
                  _etichetta,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (stato == StatoLezione.pianificata) ...[
          if (onAvvia != null)
            TextButton.icon(
              onPressed: onAvvia,
              icon: const Icon(Icons.play_arrow, size: 16),
              label: const Text('Avvia lezione'),
            ),
          if (onModifica != null)
            TextButton.icon(
              onPressed: onModifica,
              icon: const Icon(Icons.edit, size: 16),
              label: const Text('Modifica'),
            ),
        ],
        if (stato == StatoLezione.inCorso && onFirma != null)
          TextButton.icon(
            onPressed: onFirma,
            icon: const Icon(Icons.draw, size: 16),
            label: const Text('Firma e completa'),
          ),
      ],
    );
  }
}
