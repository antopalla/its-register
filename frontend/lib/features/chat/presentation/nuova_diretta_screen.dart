import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/chat/domain/chat_repository_providers.dart';
import 'package:frontend/features/chat/domain/conversazioni_provider.dart';
import 'package:frontend/shared/models/enums/tipo_conversazione.dart';
import 'package:frontend/shared/models/request/conversazione_request.dart';
import 'package:frontend/shared/models/response/utente_ridotto_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata creazione chat diretta.
///
/// Mostra i contatti disponibili per il ruolo del chiamante (backend-filtered).
/// ShadSelect per filtrare per ruolo, ShadInput per ricerca per nome.
/// Ogni voce mostra "Nome Cognome (Ruolo)".
class NuovaDirettaScreen extends ConsumerStatefulWidget {
  const NuovaDirettaScreen({super.key});

  @override
  ConsumerState<NuovaDirettaScreen> createState() => _NuovaDirettaScreenState();
}

class _NuovaDirettaScreenState extends ConsumerState<NuovaDirettaScreen> {
  String _query = '';
  String? _ruoloFiltro;
  bool _loading = false;

  /// Crea una chat diretta con l'utente selezionato e naviga alla schermata chat.
  Future<void> _apriDiretta(UtenteRidottoResponse contatto) async {
    setState(() => _loading = true);
    try {
      final conv = await ref.read(conversazioniProvider.notifier).crea(
            ConversazioneRequest(
              tipo: TipoConversazione.diretta,
              partecipantiIds: [contatto.id],
            ),
          );
      if (mounted) {
        // Auto-seleziona nel ChatShellScreen al ritorno
        ref.read(selectedChatProvider.notifier).state = conv;
        context.go(RouteConstants.chat);
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final contattiAsync = ref.watch(contattiChatProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuova Chat Diretta'),
        automaticallyImplyLeading: true,
      ),
      body: contattiAsync.when(
        data: (contatti) {
          // Ricava ruoli unici per il filtro
          final ruoli = contatti.map((c) => c.ruolo).toSet().toList()..sort();

          // Applica filtri
          final filtrati = contatti.where((c) {
            final matchRuolo =
                _ruoloFiltro == null || c.ruolo == _ruoloFiltro;
            final matchQuery = _query.isEmpty ||
                c.nome.toLowerCase().contains(_query) ||
                c.cognome.toLowerCase().contains(_query);
            return matchRuolo && matchQuery;
          }).toList();

          return Column(
            children: [
              // --- Barra filtri ---
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Filtro ruolo
                    SizedBox(
                      width: 180,
                      child: ShadSelect<String>(
                        placeholder: const Text('Tutti i ruoli'),
                        selectedOptionBuilder: (context, value) =>
                            Text(value),
                        onChanged: (v) => setState(
                          () => _ruoloFiltro =
                              (v == null || v.isEmpty) ? null : v,
                        ),
                        options: [
                          const ShadOption(
                              value: '', child: Text('Tutti i ruoli')),
                          ...ruoli.map((r) =>
                              ShadOption(value: r, child: Text(r))),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Ricerca per nome
                    Expanded(
                      child: ShadInput(
                        placeholder: const Text('Cerca per nome...'),
                        leading: const Icon(Icons.search, size: 16),
                        onChanged: (v) =>
                            setState(() => _query = v.toLowerCase()),
                      ),
                    ),
                  ],
                ),
              ),

              // --- Lista contatti ---
              Expanded(
                child: filtrati.isEmpty
                    ? const Center(child: Text('Nessun contatto trovato'))
                    : ListView.builder(
                        itemCount: filtrati.length,
                        itemBuilder: (ctx, i) {
                          final c = filtrati[i];
                          final label =
                              '${c.nome} ${c.cognome} (${c.ruolo})';
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4),
                            child: ShadCard(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: Theme.of(context)
                                        .colorScheme
                                        .secondaryContainer,
                                    child: Text(
                                      c.nome.isNotEmpty
                                          ? c.nome[0].toUpperCase()
                                          : '?',
                                      style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          label,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w500),
                                        ),
                                        Text(
                                          c.username,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  ShadButton.ghost(
                                    onPressed:
                                        _loading ? null : () => _apriDiretta(c),
                                    leading: const Icon(
                                        Icons.chat_bubble_outline,
                                        size: 16),
                                    child: const Text('Avvia'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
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
                onPressed: () => ref.invalidate(contattiChatProvider),
                child: const Text('Riprova'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
