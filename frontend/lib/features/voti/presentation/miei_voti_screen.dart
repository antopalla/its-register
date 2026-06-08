import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/features/voti/domain/voti_provider.dart';
import 'package:frontend/shared/models/response/voto_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata voti dello studente per ROLE_STUDENTE.
///
/// Lista moduli con voti IN_ITINERE e FINALE.
class MieiVotiScreen extends ConsumerStatefulWidget {
  const MieiVotiScreen({super.key});

  @override
  ConsumerState<MieiVotiScreen> createState() => _MieiVotiScreenState();
}

class _MieiVotiScreenState extends ConsumerState<MieiVotiScreen> {
  int? _loadedUserId;

  @override
  Widget build(BuildContext context) {
    final userId = ref.watch(authStateProvider.select((s) => s.userId));
    if (userId != null && userId != _loadedUserId) {
      _loadedUserId = userId;
      Future.microtask(() {
        if (!mounted) return;
        ref.read(votiProvider.notifier).caricaPerStudente(userId);
      });
    }

    final votiAsync = ref.watch(votiProvider);

    return WebContentArea(
      child: votiAsync.when(
        data: (voti) {
          if (voti.isEmpty) {
            return const Center(child: Text('Nessun voto registrato'));
          }
          // Raggruppa per modulo
          final perModulo = <int, List<VotoResponse>>{};
          for (final v in voti) {
            perModulo.putIfAbsent(v.moduloId, () => []).add(v);
          }
          final moduli = perModulo.entries.toList();
          return ListView.builder(
            itemCount: moduli.length,
            itemBuilder: (ctx, i) {
              final entry = moduli[i];
              final nomeModulo = entry.value.first.moduloNome;
              final itinere = entry.value
                  .where((v) => v.tipo.toUpperCase() == 'IN_ITINERE')
                  .firstOrNull;
              final finale = entry.value
                  .where((v) => v.tipo.toUpperCase() == 'FINALE')
                  .firstOrNull;
              return ShadCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nomeModulo,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _VotoBox(
                          etichetta: 'In itinere',
                          voto: itinere?.valore,
                        ),
                        const SizedBox(width: 12),
                        _VotoBox(etichetta: 'Finale', voto: finale?.valore),
                      ],
                    ),
                    if (itinere?.note != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Note: ${itinere!.note}',
                          style: Theme.of(context).textTheme.bodySmall,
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

class _VotoBox extends StatelessWidget {
  const _VotoBox({required this.etichetta, required this.voto});

  final String etichetta;
  final double? voto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: voto != null ? Colors.green.shade50 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: voto != null ? Colors.green.shade200 : Colors.grey.shade300,
        ),
      ),
      child: Column(
        children: [
          Text(etichetta, style: Theme.of(context).textTheme.bodySmall),
          Text(
            voto != null ? voto!.toStringAsFixed(1) : '--',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: voto != null ? Colors.green.shade700 : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
