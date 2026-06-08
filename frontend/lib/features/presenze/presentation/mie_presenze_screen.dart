import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/monte_ore_badge.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata riepilogo presenze per ROLE_STUDENTE.
///
/// Riepilogo per modulo: ore totali, ore assenza, percentuale.
/// MonteOreBadge. Alert SOGLIA_ASSENZE_SUPERATA.
class MiePresenzeScreen extends ConsumerWidget {
  const MiePresenzeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lezioniAsync = ref.watch(lezioniCompletateProvider);

    return WebContentArea(
      child: lezioniAsync.when(
        data: (lezioni) {
          // Raggruppa lezioni completate per modulo
          final perModulo = <int, _StatModulo>{};
          for (final l in lezioni) {
            final m = perModulo.putIfAbsent(
              l.moduloId,
              () => _StatModulo(
                nomeModulo: l.moduloNome,
                oreTotali: 0,
                oreAssenza: 0,
              ),
            );
            final durataOre = (l.orarioFine.hour * 60 +
                    l.orarioFine.minute -
                    l.orarioInizio.hour * 60 -
                    l.orarioInizio.minute) /
                60.0;
            perModulo[l.moduloId] = _StatModulo(
              nomeModulo: m.nomeModulo,
              oreTotali: m.oreTotali + durataOre,
              oreAssenza: m.oreAssenza + (l.oreAssenzaPersonale ?? 0.0),
            );
          }
          if (perModulo.isEmpty) {
            return const Center(child: Text('Nessuna lezione completata'));
          }
          return ListView.builder(
            itemCount: perModulo.length,
            itemBuilder: (ctx, i) {
              final entry = perModulo.entries.elementAt(i);
              final stat = entry.value;
              final percentuale = stat.oreTotali > 0
                  ? ((stat.oreTotali - stat.oreAssenza) /
                          stat.oreTotali *
                          100)
                      .clamp(0.0, 100.0)
                  : 0.0;
              return ShadCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              stat.nomeModulo,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          MonteOreBadge(
                            oreAssenza: stat.oreAssenza,
                            soglia: stat.oreTotali * 0.25,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Ore totali: ${stat.oreTotali.toStringAsFixed(1)}h',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            'Presenza: ${percentuale.toStringAsFixed(0)}%',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: percentuale < 75
                                      ? Colors.red
                                      : Colors.green,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: percentuale / 100,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          percentuale < 75 ? Colors.red : Colors.green,
                        ),
                      ),
                    ],
                  ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              AppSnackbar.messageFor(e),
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatModulo {
  const _StatModulo({
    required this.nomeModulo,
    required this.oreTotali,
    required this.oreAssenza,
  });

  final String nomeModulo;
  final double oreTotali;
  final double oreAssenza;
}
