import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/chat/domain/conversazioni_provider.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/conversazione_tile.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata lista conversazioni chat.
///
/// Lista con ConversazioneTile per tutti i ruoli autenticati.
/// FAB "Nuovo Gruppo" per ADMIN/TUTOR/TUTOR_AZ: apre NuovoGruppoScreen.
/// FAB "Nuova Diretta" per tutti: apre NuovaDirettaScreen.
class ConversazioniListScreen extends ConsumerWidget {
  const ConversazioniListScreen({super.key});

  /// Ruoli abilitati a creare conversazioni di gruppo.
  bool _puoCreareGruppo(String? ruolo) =>
      ruolo == 'ADMIN' || ruolo == 'TUTOR' || ruolo == 'TUTOR_AZ';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final convAsync = ref.watch(conversazioniProvider);
    final authState = ref.watch(authStateProvider);

    return WebContentArea(
      child: Stack(
        children: [
          convAsync.when(
            data: (conversazioni) {
              if (conversazioni.isEmpty) {
                return const Center(child: Text('Nessuna conversazione'));
              }
              return ListView.builder(
                itemCount: conversazioni.length,
                itemBuilder: (ctx, i) => ConversazioneTile(
                  conversazione: conversazioni[i],
                  onTap: () => context.push(
                    '${RouteConstants.chat}/${conversazioni[i].id}',
                  ),
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      AppSnackbar.messageFor(e),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.error),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ShadButton.outline(
                    onPressed: () => ref.invalidate(conversazioniProvider),
                    child: const Text('Riprova'),
                  ),
                ],
              ),
            ),
          ),

          // --- FAB colonna (basso destra) ---
          Positioned(
            right: 16,
            bottom: 16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Nuovo Gruppo (solo ADMIN/TUTOR/TUTOR_AZ)
                if (_puoCreareGruppo(authState.ruolo)) ...[
                  FloatingActionButton.extended(
                    heroTag: 'fab_gruppo',
                    onPressed: () =>
                        context.push(RouteConstants.chatNuovoGruppo),
                    icon: const Icon(Icons.group_add),
                    label: const Text('Nuovo Gruppo'),
                  ),
                  const SizedBox(height: 8),
                ],
                // Nuova Diretta (tutti i ruoli)
                FloatingActionButton.extended(
                  heroTag: 'fab_diretta',
                  onPressed: () =>
                      context.push(RouteConstants.chatNuovaDiretta),
                  icon: const Icon(Icons.person_add_outlined),
                  label: const Text('Nuova Diretta'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
