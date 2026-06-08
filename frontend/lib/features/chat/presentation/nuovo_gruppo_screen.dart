import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/chat/domain/chat_repository_providers.dart';
import 'package:frontend/features/chat/domain/conversazioni_provider.dart';
import 'package:frontend/shared/models/enums/tipo_conversazione.dart';
import 'package:frontend/shared/models/request/conversazione_request.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata creazione gruppo chat.
///
/// Campo nome obbligatorio, ShadSelect filtro ruolo,
/// ShadInput ricerca per nome, lista con checkbox ShadCard.
/// Partecipanti provenienti da [contattiChatProvider] (filtrati per ruolo).
class NuovoGruppoScreen extends ConsumerStatefulWidget {
  const NuovoGruppoScreen({super.key});

  @override
  ConsumerState<NuovoGruppoScreen> createState() => _NuovoGruppoScreenState();
}

class _NuovoGruppoScreenState extends ConsumerState<NuovoGruppoScreen> {
  final _nomeCtrl = TextEditingController();
  final Set<int> _selezionati = {};
  bool _loading = false;
  String _query = '';
  String? _ruoloFiltro;

  @override
  void dispose() {
    _nomeCtrl.dispose();
    super.dispose();
  }

  /// Crea il gruppo e naviga alla schermata chat appena creata.
  Future<void> _crea() async {
    if (_nomeCtrl.text.trim().isEmpty) {
      AppSnackbar.showWarning(context, 'Inserisci il nome del gruppo');
      return;
    }
    setState(() => _loading = true);
    try {
      final conv = await ref
          .read(conversazioniProvider.notifier)
          .crea(
            ConversazioneRequest(
              tipo: TipoConversazione.gruppo,
              nome: _nomeCtrl.text.trim(),
              partecipantiIds: _selezionati.toList(),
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
        title: const Text('Nuovo Gruppo'),
        automaticallyImplyLeading: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ShadButton(
              onPressed: _loading ? null : _crea,
              leading: _loading
                  ? const SizedBox(
                      height: 14,
                      width: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.check, size: 16),
              child: const Text('Crea'),
            ),
          ),
        ],
      ),
      body: contattiAsync.when(
        data: (contatti) {
          final ruoli = contatti.map((c) => c.ruolo).toSet().toList()..sort();

          final filtrati = contatti.where((c) {
            final matchRuolo = _ruoloFiltro == null || c.ruolo == _ruoloFiltro;
            final matchQuery =
                _query.isEmpty ||
                c.nome.toLowerCase().contains(_query) ||
                c.cognome.toLowerCase().contains(_query);
            return matchRuolo && matchQuery;
          }).toList();

          return Column(
            children: [
              // --- Nome gruppo ---
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: ShadInput(
                  controller: _nomeCtrl,
                  placeholder: const Text('Nome gruppo *'),
                ),
              ),

              // --- Barra filtri ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    SizedBox(
                      width: 160,
                      child: ShadSelect<String>(
                        placeholder: const Text('Tutti i ruoli'),
                        selectedOptionBuilder: (ctx, v) => Text(v),
                        onChanged: (v) => setState(
                          () => _ruoloFiltro = (v == null || v.isEmpty)
                              ? null
                              : v,
                        ),
                        options: [
                          const ShadOption(
                            value: '',
                            child: Text('Tutti i ruoli'),
                          ),
                          ...ruoli.map(
                            (r) => ShadOption(value: r, child: Text(r)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ShadInput(
                        placeholder: const Text('Cerca partecipanti...'),
                        leading: const Icon(Icons.search, size: 16),
                        onChanged: (v) =>
                            setState(() => _query = v.toLowerCase()),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // --- Lista selezione partecipanti ---
              Expanded(
                child: filtrati.isEmpty
                    ? const Center(child: Text('Nessun contatto disponibile'))
                    : ListView.builder(
                        itemCount: filtrati.length,
                        itemBuilder: (ctx, i) {
                          final u = filtrati[i];
                          final isSelected = _selezionati.contains(u.id);
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 4,
                            ),
                            child: ShadCard(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: InkWell(
                                onTap: () => setState(() {
                                  if (isSelected) {
                                    _selezionati.remove(u.id);
                                  } else {
                                    _selezionati.add(u.id);
                                  }
                                }),
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: isSelected,
                                      onChanged: (v) => setState(() {
                                        if (v == true) {
                                          _selezionati.add(u.id);
                                        } else {
                                          _selezionati.remove(u.id);
                                        }
                                      }),
                                    ),
                                    const SizedBox(width: 8),
                                    CircleAvatar(
                                      backgroundColor: Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer,
                                      child: Text(
                                        u.nome.isNotEmpty
                                            ? u.nome[0].toUpperCase()
                                            : '?',
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        '${u.nome} ${u.cognome} (${u.ruolo})',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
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
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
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
