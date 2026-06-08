import 'package:flutter/material.dart';

/// Badge colorato con le ore di assenza di uno studente.
///
/// Colore in base alla soglia:
/// - Verde: [oreAssenza] < [soglia] * 0.5
/// - Arancione: [oreAssenza] < [soglia]
/// - Rosso: [oreAssenza] >= [soglia]
class MonteOreBadge extends StatelessWidget {
  const MonteOreBadge({
    super.key,
    required this.oreAssenza,
    required this.soglia,
  });

  final double oreAssenza;
  final double soglia;

  Color get _colore {
    if (oreAssenza >= soglia) return Colors.red.shade600;
    if (oreAssenza >= soglia * 0.5) return Colors.orange.shade600;
    return Colors.green.shade600;
  }

  String get _label {
    final h = oreAssenza.toStringAsFixed(1);
    return '${h}h';
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Ore Assenza: $_label',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: _colore,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          _label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
