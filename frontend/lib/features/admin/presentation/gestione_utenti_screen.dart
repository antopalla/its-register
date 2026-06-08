import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/credenziali_bottom_sheet.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata lista utenti con filtri, ShadTable paginata e CRUD per ROLE_ADMIN.
class GestioneUtentiScreen extends ConsumerStatefulWidget {
  const GestioneUtentiScreen({super.key});

  @override
  ConsumerState<GestioneUtentiScreen> createState() =>
      _GestioneUtentiScreenState();
}

class _GestioneUtentiScreenState extends ConsumerState<GestioneUtentiScreen> {
  String _ricerca = '';
  String? _filtroRuolo;
  int _currentPage = 1;
  static const int _pageSize = 20;

  List<UtenteResponse> _filtra(List<UtenteResponse> utenti) {
    return utenti.where((u) {
      final q = _ricerca.toLowerCase();
      if (q.isNotEmpty &&
          !u.nome.toLowerCase().contains(q) &&
          !u.cognome.toLowerCase().contains(q) &&
          !u.username.toLowerCase().contains(q)) { return false; }
      if (_filtroRuolo != null && u.ruolo != _filtroRuolo) { return false; }
      return true;
    }).toList();
  }

  List<UtenteResponse> _paginatedItems(List<UtenteResponse> items) {
    return items
        .skip((_currentPage - 1) * _pageSize)
        .take(_pageSize)
        .toList();
  }

  int _totalPages(int totalCount) {
    return (totalCount / _pageSize).ceil().clamp(1, 9999);
  }

  Future<void> _elimina(UtenteResponse utente) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDialog(
        titolo: 'Disattiva utente',
        messaggio:
            'Vuoi disattivare ${utente.nome} ${utente.cognome}? L\'utente non potrà più accedere.',
        coloreConferma: Colors.red,
      ),
    );
    if (confirmed == true && mounted) {
      try {
        await ref.read(utentiProvider.notifier).elimina(utente.id);
      } catch (e) {
        if (mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }

  Future<void> _resetPassword(UtenteResponse utente) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => ConfirmDialog(
        titolo: 'Reset password',
        messaggio:
            'Generare una nuova password temporanea per ${utente.nome} ${utente.cognome}?',
      ),
    );
    if (confirmed == true && mounted) {
      try {
        final credenziali =
            await ref.read(utentiProvider.notifier).resetPassword(utente.id);
        if (mounted) {
          await CredenzialiBottomSheet.mostra(
            context: context,
            username: utente.username,
            ruolo: utente.ruolo,
            credenziali: credenziali,
            onDownload: () async {
              final bytes = await ref.read(utenteRepositoryProvider).scaricaCredenziali(utente.id);
              downloadFileBrowser(bytes, '${utente.username}_credenziali.txt');
            },
          );
        }
      } catch (e) {
        if (mounted) {
          AppSnackbar.showError(context, e);
        }
      }
    }
  }

  Widget _buildFiltri() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ShadInput(
                  placeholder: const Text('Cerca per nome, cognome, username...'),
                  leading: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.search, size: 18),
                  ),
                  onChanged: (v) => setState(() {
                    _ricerca = v;
                    _currentPage = 1;
                  }),
                ),
              ),
              const SizedBox(width: 12),
              ShadButton(
                onPressed: () => context.push(RouteConstants.adminNuovoUtente),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.person_add, size: 18),
                    SizedBox(width: 8),
                    Text('Nuovo utente'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButton<String?>(
                  value: _filtroRuolo,
                  isExpanded: true,
                  hint: const Text('Tutti'),
                  underline: const SizedBox.shrink(),
                  items: const [
                    DropdownMenuItem(value: null, child: Text('Tutti')),
                    DropdownMenuItem(value: 'ADMIN', child: Text('ADMIN')),
                    DropdownMenuItem(value: 'TUTOR', child: Text('TUTOR')),
                    DropdownMenuItem(value: 'TUTOR_AZ', child: Text('TUTOR_AZ')),
                    DropdownMenuItem(value: 'DOCENTE', child: Text('DOCENTE')),
                    DropdownMenuItem(value: 'STUDENTE', child: Text('STUDENTE')),
                  ],
                  onChanged: (v) => WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) setState(() { _filtroRuolo = v; _currentPage = 1; });
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAzioniCell(BuildContext context, UtenteResponse utente) {
    return Center(
      child: PopupMenuButton<String>(
        icon: const Icon(Icons.more_vert, size: 18),
        padding: EdgeInsets.zero,
        itemBuilder: (_) => const [
          PopupMenuItem(
            value: 'modifica',
            child: ListTile(
              leading: Icon(Icons.edit_outlined),
              title: Text('Modifica'),
              dense: true,
            ),
          ),
          PopupMenuItem(
            value: 'reset',
            child: ListTile(
              leading: Icon(Icons.lock_reset),
              title: Text('Reset password'),
              dense: true,
            ),
          ),
          PopupMenuItem(
            value: 'elimina',
            child: ListTile(
              leading: Icon(Icons.person_off, color: Colors.red),
              title: Text('Disattiva', style: TextStyle(color: Colors.red)),
              dense: true,
            ),
          ),
        ],
        onSelected: (v) {
          if (v == 'modifica') {
            context.push(
              RouteConstants.adminNuovoUtente
                  .replaceFirst('nuovo', '${utente.id}'),
            );
          } else if (v == 'elimina') {
            _elimina(utente);
          } else if (v == 'reset') {
            _resetPassword(utente);
          }
        },
      ),
    );
  }

  Widget _buildPaginationBar(List<UtenteResponse> filtrati) {
    final totalPages = _totalPages(filtrati.length);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text('Pagina $_currentPage di $totalPages'),
          const SizedBox(width: 8),
          ShadButton.outline(
            onPressed: _currentPage > 1
                ? () => setState(() {
                      _currentPage--;
                    })
                : null,
            child: const Text('Precedente'),
          ),
          const SizedBox(width: 4),
          ShadButton.outline(
            onPressed: _currentPage < totalPages
                ? () => setState(() {
                      _currentPage++;
                    })
                : null,
            child: const Text('Successivo'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final utentiAsync = ref.watch(utentiProvider);

    return WebContentArea(
      child: Column(
        children: [
          _buildFiltri(),
          Expanded(
            child: utentiAsync.when(
              data: (utenti) {
                final filtrati = _filtra(utenti);
                if (filtrati.isEmpty) {
                  return const Center(child: Text('Nessun utente trovato'));
                }
                final pageItems = _paginatedItems(filtrati);
                return Column(
                  children: [
                    Expanded(
                      child: ShadTable(
                        columnCount: 4,
                        rowCount: pageItems.length,
                        pinnedRowCount: 1,
                        columnSpanExtent: (index) {
                          if (index == 0) return const FractionalTableSpanExtent(0.3); // Nome 30%
                          if (index == 1) return const FractionalTableSpanExtent(0.3); // Username 30%
                          if (index == 2) return const FractionalTableSpanExtent(0.25); // Ruolo 25%
                          return const FractionalTableSpanExtent(0.15);                 // Azioni 15%
                        },
                        header: (context, col) => ShadTableCell.header(
                          child: Text(
                              ['Nome', 'Username', 'Ruolo', ''][col]),
                        ),
                        builder: (context, vicinity) {
                          final utente = pageItems[vicinity.row];
                          return ShadTableCell(
                            child: switch (vicinity.column) {
                              0 => Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        '${utente.nome} ${utente.cognome}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (!utente.attivo) ...[
                                      const SizedBox(width: 6),
                                      const ShadBadge(
                                        backgroundColor: Colors.red,
                                        child: Text(
                                          'Disattivato',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              1 => Text(utente.username,
                                  overflow: TextOverflow.ellipsis),
                              2 => Text(utente.ruolo),
                              3 => _buildAzioniCell(context, utente),
                              _ => const SizedBox.shrink(),
                            },
                          );
                        },
                      ),
                    ),
                    _buildPaginationBar(filtrati),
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
                    ShadButton(
                      onPressed: () =>
                          ref.invalidate(utentiProvider),
                      child: const Text('Riprova'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
