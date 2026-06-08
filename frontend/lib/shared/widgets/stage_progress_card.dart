import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/shared/models/enums/stato_stage.dart';
import 'package:frontend/shared/models/response/stage_response.dart';

/// Card di riepilogo per uno stage.
///
/// Mostra azienda, tutor aziendale, periodo, barra progresso
/// oreSvolte/oreTotali e chip stato (ATTIVO/COMPLETATO/INTERROTTO).
class StageProgressCard extends StatelessWidget {
  const StageProgressCard({
    super.key,
    required this.stage,
    this.oreSvolte = 0,
    this.onTap,
  });

  final StageResponse stage;
  final int oreSvolte;
  final VoidCallback? onTap;

  Color _coloreStato(StatoStage stato) {
    switch (stato) {
      case StatoStage.attivo:
        return Colors.green.shade600;
      case StatoStage.completato:
        return Colors.blue.shade600;
      case StatoStage.interrotto:
        return Colors.red.shade600;
    }
  }

  String _etichettaStato(StatoStage stato) {
    switch (stato) {
      case StatoStage.attivo:
        return 'Attivo';
      case StatoStage.completato:
        return 'Completato';
      case StatoStage.interrotto:
        return 'Interrotto';
    }
  }

  double get _progressoOre {
    final totali = stage.oreTotali;
    if (totali == null || totali == 0) return 0.0;
    return (oreSvolte / totali).clamp(0.0, 1.0);
  }

  StatoStage get _stato {
    return StatoStage.values.firstWhere(
      (s) => s.name.toUpperCase() == stage.stato.toUpperCase(),
      orElse: () => StatoStage.attivo,
    );
  }

  @override
  Widget build(BuildContext context) {
    final stato = _stato;
    final studente = '${stage.studenteNome} ${stage.studenteCognome}';

    return Semantics(
      label:
          'Stage di $studente presso ${stage.aziendaNome}, stato: ${_etichettaStato(stato)}',
      child: ShadCard(
        padding: EdgeInsets.zero,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            studente,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            stage.aziendaNome,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    ShadBadge(
                      backgroundColor: _coloreStato(stato),
                      child: Text(
                        _etichettaStato(stato),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 16,
                  runSpacing: 10,
                  children: [
                    _InfoPill(
                      icon: Icons.calendar_today_outlined,
                      label:
                          'Periodo ${_formatData(stage.dataInizio)}${stage.dataFine != null ? ' - ${_formatData(stage.dataFine!)}' : ''}',
                    ),
                    _InfoPill(
                      icon: Icons.person_outline,
                      label: stage.tutorAziendaleNome == null
                          ? 'Tutor aziendale non assegnato'
                          : 'Tutor ${stage.tutorAziendaleNome}',
                    ),
                    if (stage.oreTotali != null)
                      _InfoPill(
                        icon: Icons.schedule_outlined,
                        label: 'Ore $oreSvolte / ${stage.oreTotali}',
                      ),
                  ],
                ),
                if (stage.oreTotali != null) ...[
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Avanzamento',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${(_progressoOre * 100).toStringAsFixed(0)}%',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: _progressoOre,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(999),
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      _coloreStato(stato),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatData(String dataIso) => DateFormatter.fromIso(dataIso);
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.grey.shade700),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
