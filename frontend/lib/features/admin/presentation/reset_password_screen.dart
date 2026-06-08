import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/confirm_dialog.dart';
import 'package:frontend/shared/widgets/credenziali_bottom_sheet.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Schermata reset password per ROLE_ADMIN.
///
/// Lista paginata ShadTable di tutti gli utenti attivi con ricerca nome/cognome
/// e filtro per ruolo. Il menu azioni (3-dot) offre solo "Ripristina" per
/// qualsiasi utente attivo. Utenti con passwordDaModificare=true
/// mostrano il badge "Reset richiesto" nella colonna Stato.
/// Gli utenti inattivi sono esclusi dalla lista.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  String _ricerca = '';
  String? _filtroRuolo;
  int _currentPage = 1;
  static const int _pageSize = 20;

  List<UtenteResponse> _filtra(List<UtenteResponse> utenti) {
    return utenti.where((u) {
      if (!u.attivo) return false; // solo utenti attivi
      final q = _ricerca.toLowerCase();
      if (q.isNotEmpty &&
          !u.nome.toLowerCase().contains(q) &&
          !u.cognome.toLowerCase().contains(q)) {
        return false;
      }
      if (_filtroRuolo != null && u.ruolo != _filtroRuolo) return false;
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
              final bytes = await ref
                  .read(utenteRepositoryProvider)
                  .scaricaCredenziali(utente.id);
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
          ShadInput(
            placeholder: const Text('Cerca per nome o cognome...'),
            leading: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.search, size: 18),
            ),
            onChanged: (v) => setState(() {
              _ricerca = v;
              _currentPage = 1;
            }),
          ),
          const SizedBox(height: 8),
          DropdownButton<String?>(
            value: _filtroRuolo,
            isExpanded: true,
            hint: const Text('Tutti i ruoli'),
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
            value: 'reset',
            child: ListTile(
              leading: Icon(Icons.lock_reset),
              title: Text('Ripristina'),
              dense: true,
            ),
          ),
        ],
        onSelected: (v) {
          if (v == 'reset') _resetPassword(utente);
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
                  return const Center(
                    child: Text('Nessun utente attivo trovato'),
                  );
                }
                final pageItems = _paginatedItems(filtrati);
                return Column(
                  children: [
                    Expanded(
                      child: ShadTable(
                        columnCount: 5,
                        rowCount: pageItems.length,
                        pinnedRowCount: 1,
                        columnSpanExtent: (index) {
                          if (index == 0) return const FractionalTableSpanExtent(0.25); // Nome
                          if (index == 1) return const FractionalTableSpanExtent(0.20); // Username
                          if (index == 2) return const FractionalTableSpanExtent(0.20); // Ruolo
                          if (index == 3) return const FractionalTableSpanExtent(0.20); // Stato
                          return const FractionalTableSpanExtent(0.15);                 // Azioni
                        },
                        header: (context, col) => ShadTableCell.header(
                          child: Text(
                              ['Nome', 'Username', 'Ruolo', 'Stato', ''][col]),
                        ),
                        builder: (context, vicinity) {
                          final utente = pageItems[vicinity.row];
                          return ShadTableCell(
                            child: switch (vicinity.column) {
                              0 => Text(
                                  '${utente.nome} ${utente.cognome}',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              1 => Text(utente.username,
                                  overflow: TextOverflow.ellipsis),
                              2 => Text(utente.ruolo),
                              3 => utente.passwordDaModificare
                                  ? const ShadBadge(
                                      backgroundColor: Colors.blueGrey,
                                      child: Text(
                                        'Reset richiesto',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                              4 => _buildAzioniCell(context, utente),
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
                      onPressed: () => ref.invalidate(utentiProvider),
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
