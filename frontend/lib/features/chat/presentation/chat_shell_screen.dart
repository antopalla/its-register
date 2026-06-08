import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/chat/domain/chat_provider.dart';
import 'package:frontend/features/chat/domain/chat_repository_providers.dart';
import 'package:frontend/features/chat/domain/conversazioni_provider.dart';
import 'package:frontend/features/notifiche/domain/notifiche_provider.dart';
import 'package:frontend/shared/models/response/conversazione_response.dart';
import 'package:frontend/shared/models/response/message_response.dart';
import 'package:frontend/shared/models/response/notifica_response.dart';
import 'package:frontend/shared/widgets/conversazione_tile.dart';

/// Schermata master-detail per la chat: rimane all'interno del web shell.
///
/// Layout desktop:
/// ```
/// ┌─────────────────────────────────────────────────────────┐
/// │  NavBar  │  Lista conversazioni (300px)  │  Area chat   │
/// │ (shell)  │                               │  (flex)      │
/// └─────────────────────────────────────────────────────────┘
/// ```
///
/// Il pannello sinistro mostra la lista delle conversazioni con i pulsanti
/// di creazione in testa. Il pannello destro mostra i messaggi della
/// conversazione selezionata, o uno stato vuoto se nessuna è selezionata.
class ChatShellScreen extends ConsumerStatefulWidget {
  const ChatShellScreen({super.key});

  @override
  ConsumerState<ChatShellScreen> createState() => _ChatShellScreenState();
}

class _ChatShellScreenState extends ConsumerState<ChatShellScreen> {
  ConversazioneResponse? _selected;

  static const double _listPanelWidth = 300.0;

  @override
  void initState() {
    super.initState();
    // Safety net: invalida le conversazioni ad ogni mount dello schermo.
    // Il refresh principale è gestito da RoleAwareWebShell (che invalida
    // prima di context.go('/chat')) ma questo coprono anche i deep link
    // e il primo caricamento dell'app.
    Future.microtask(() {
      if (mounted) ref.invalidate(conversazioniProvider);
    });
  }

  bool _puoCreareGruppo(String? ruolo) =>
      ruolo == 'ADMIN' || ruolo == 'TUTOR' || ruolo == 'TUTOR_AZ';

  @override
  Widget build(BuildContext context) {
    // Auto-seleziona la conversazione appena creata (da NuovaDiretta / NuovoGruppo).
    ref.listen<ConversazioneResponse?>(selectedChatProvider, (_, next) {
      if (next != null) {
        setState(() => _selected = next);
        ref.read(selectedChatProvider.notifier).state = null;
      }
    });

    // Aggiorna la lista conversazioni quando arriva una notifica NUOVO_MESSAGGIO
    // via WebSocket: gestisce il caso "qualcuno ha aperto una chat con me mentre
    // ero già loggato" (la conversazione non era nella lista al caricamento iniziale).
    ref.listen<AsyncValue<List<NotificaResponse>>>(notificheProvider,
        (prev, next) {
      final prevLen = prev?.valueOrNull?.length ?? 0;
      final nextLen = next.valueOrNull?.length ?? 0;
      if (nextLen > prevLen) {
        // Nuova notifica arrivata via push: aggiorna la lista conversazioni
        // (potrebbe esserci una nuova conversazione non ancora caricata).
        ref.invalidate(conversazioniProvider);
      }
    });

    final convAsync = ref.watch(conversazioniProvider);
    final authState = ref.watch(authStateProvider);

    return Row(
      children: [
        // ─── Pannello sinistro: lista conversazioni ─────────────────────────
        SizedBox(
          width: _listPanelWidth,
          child: Column(
            children: [
              // Intestazione con pulsanti creazione
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Conversazioni',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (_puoCreareGruppo(authState.ruolo))
                      IconButton(
                        icon: const Icon(Icons.group_add, size: 20),
                        tooltip: 'Nuovo Gruppo',
                        visualDensity: VisualDensity.compact,
                        onPressed: () =>
                            context.push(RouteConstants.chatNuovoGruppo),
                      ),
                    IconButton(
                      icon: const Icon(Icons.person_add_outlined, size: 20),
                      tooltip: 'Nuova Diretta',
                      visualDensity: VisualDensity.compact,
                      onPressed: () =>
                          context.push(RouteConstants.chatNuovaDiretta),
                    ),
                  ],
                ),
              ),

              // Lista conversazioni
              Expanded(
                child: convAsync.when(
                  data: (conversazioni) {
                    if (conversazioni.isEmpty) {
                      return const Center(
                        child: Text(
                          'Nessuna conversazione',
                          style: TextStyle(color: Colors.grey),
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: conversazioni.length,
                      itemBuilder: (ctx, i) {
                        final conv = conversazioni[i];
                        final isSelected = _selected?.id == conv.id;
                        return ColoredBox(
                          color: isSelected
                              ? Theme.of(context)
                                  .colorScheme
                                  .primaryContainer
                                  .withValues(alpha: 0.35)
                              : Colors.transparent,
                          child: ConversazioneTile(
                            conversazione: conv,
                            onTap: () => setState(() => _selected = conv),
                          ),
                        );
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Errore: $e',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 8),
                          ShadButton.outline(
                            onPressed: () =>
                                ref.invalidate(conversazioniProvider),
                            child: const Text('Riprova'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // ─── Divisore verticale ─────────────────────────────────────────────
        VerticalDivider(
          width: 1,
          thickness: 1,
          color: Colors.grey.shade200,
        ),

        // ─── Pannello destro: area chat ──────────────────────────────────────
        Expanded(
          child: _selected == null
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 48,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Seleziona una conversazione',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : _InlineChatPanel(
                  key: ValueKey(_selected!.id),
                  conversazione: _selected!,
                  onDelete: () => setState(() => _selected = null),
                ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
/// Pannello chat inline: header + messaggi + input.
///
/// Non ha Scaffold proprio: vive nel pannello destro di [ChatShellScreen].
/// [key: ValueKey(conversazioneId)] garantisce il rebuild completo
/// al cambio di conversazione (svuota TextEditingController ecc.).
class _InlineChatPanel extends ConsumerStatefulWidget {
  const _InlineChatPanel({
    super.key,
    required this.conversazione,
    required this.onDelete,
  });

  final ConversazioneResponse conversazione;

  /// Callback chiamato dopo l'eliminazione confermata: deseleziona.
  final VoidCallback onDelete;

  @override
  ConsumerState<_InlineChatPanel> createState() => _InlineChatPanelState();
}

class _InlineChatPanelState extends ConsumerState<_InlineChatPanel> {
  final _textCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  bool get _isDiretta =>
      widget.conversazione.tipo.toUpperCase() == 'DIRETTA';

  String get _titolo {
    if (!_isDiretta) return widget.conversazione.nome ?? 'Gruppo';
    final pp = widget.conversazione.partecipanti;
    if (pp.isEmpty) return 'Chat Diretta';
    return pp.map((p) => '${p.nome} ${p.cognome}').join(', ');
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _invia() {
    final testo = _textCtrl.text.trim();
    if (testo.isEmpty) return;
    ref
        .read(chatSendProvider)
        .inviaMessaggio(widget.conversazione.id, testo);
    _textCtrl.clear();
  }

  void _scrollToBottom() {
    if (_scrollCtrl.hasClients) {
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _confermaElimina(BuildContext ctx) async {
    final ok = await showDialog<bool>(
      context: ctx,
      builder: (dlg) => AlertDialog(
        title: const Text('Elimina conversazione'),
        content: const Text(
          'Vuoi eliminare questa chat diretta? Non sarà possibile recuperarla.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dlg, false),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dlg, true),
            child: const Text(
              'Elimina',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      try {
        await ref
            .read(conversazioniProvider.notifier)
            .elimina(widget.conversazione.id);
        widget.onDelete();
      } catch (e) {
        if (mounted) {
          // ShadApp usa WidgetsApp (nessun ScaffoldMessenger automatico):
          // mostrare l'errore tramite dialog invece di SnackBar.
          await showDialog<void>(
            context: context,
            builder: (dlg) => AlertDialog(
              title: const Text('Errore eliminazione'),
              content: Text('$e'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dlg),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync =
        ref.watch(chatProvider(widget.conversazione.id));
    final authState = ref.watch(authStateProvider);
    // Usa wsConnectedProvider (StreamProvider reattivo) invece di
    // ref.watch(webSocketProvider).isConnected: webSocketProvider restituisce
    // sempre lo stesso oggetto: Riverpod non triggera rebuild quando
    // _isConnected cambia: indicatore bloccato al valore iniziale.
    final wsConnessa = ref.watch(wsConnectedProvider).valueOrNull ?? false;

    return Column(
      children: [
        // ─── Header ──────────────────────────────────────────────────────
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.grey.shade200),
            ),
          ),
          child: Row(
            children: [
              Icon(
                _isDiretta ? Icons.person : Icons.group,
                size: 18,
                color: Colors.grey.shade600,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _titolo,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              // Indicatore connessione WebSocket
              Tooltip(
                message: wsConnessa ? 'Connesso' : 'Disconnesso',
                child: Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: wsConnessa ? Colors.green : Colors.red,
                  ),
                ),
              ),
              // Elimina (solo DIRETTA)
              if (_isDiretta)
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: Colors.red,
                  ),
                  tooltip: 'Elimina chat',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _confermaElimina(context),
                ),
            ],
          ),
        ),

        // ─── Messaggi ────────────────────────────────────────────────────
        Expanded(
          child: messagesAsync.when(
            data: (messaggi) {
              WidgetsBinding.instance.addPostFrameCallback(
                (_) => _scrollToBottom(),
              );
              if (messaggi.isEmpty) {
                return const Center(
                  child: Text(
                    'Nessun messaggio. Inizia la conversazione!',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }
              return ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.all(8),
                itemCount: messaggi.length,
                itemBuilder: (ctx, i) {
                  final msg = messaggi[i];
                  final isMio = msg.mittenteId == authState.userId;
                  final mostraTs = i == 0 ||
                      _diffMinuti(
                            messaggi[i - 1].timestamp,
                            msg.timestamp,
                          ) >
                          5;
                  return Column(
                    children: [
                      if (mostraTs)
                        _TimestampLabel(timestamp: msg.timestamp),
                      _MessageBubble(messaggio: msg, isMio: isMio),
                    ],
                  );
                },
              );
            },
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Center(child: Text('Errore caricamento messaggi: $e')),
          ),
        ),

        // ─── Input messaggio ─────────────────────────────────────────────
        ShadCard(
          padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Scrivi un messaggio...',
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 8),
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _invia(),
                  maxLines: 3,
                  minLines: 1,
                ),
              ),
              ShadButton.ghost(
                onPressed: wsConnessa ? _invia : null,
                leading: Icon(
                  Icons.send,
                  color: wsConnessa
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                ),
                child: const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  int _diffMinuti(String ts1, String ts2) {
    try {
      return DateTime.parse(ts2)
          .difference(DateTime.parse(ts1))
          .inMinutes
          .abs();
    } catch (_) {
      return 0;
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.messaggio, required this.isMio});

  final MessageResponse messaggio;
  final bool isMio;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMio ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.50,
        ),
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isMio
              ? AppTheme.chatBubbleSent
              : AppTheme.chatBubbleReceived,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(isMio ? 12 : 0),
            bottomRight: Radius.circular(isMio ? 0 : 12),
          ),
        ),
        child: Column(
          crossAxisAlignment: isMio
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            if (!isMio)
              Text(
                messaggio.mittenteUsername,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),
              ),
            Text(
              messaggio.testo,
              style: TextStyle(
                color: isMio ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
class _TimestampLabel extends StatelessWidget {
  const _TimestampLabel({required this.timestamp});

  final String timestamp;

  String _format(String ts) {
    try {
      final dt = DateTime.parse(ts).toLocal();
      final ora = DateTime.now();
      if (dt.day == ora.day &&
          dt.month == ora.month &&
          dt.year == ora.year) {
        return '${dt.hour.toString().padLeft(2, '0')}:'
            '${dt.minute.toString().padLeft(2, '0')}';
      }
      return '${DateFormatter.formatShort(dt)} '
          '${dt.hour.toString().padLeft(2, '0')}:'
          '${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return timestamp;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: Text(
          _format(timestamp),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
        ),
      ),
    );
  }
}
