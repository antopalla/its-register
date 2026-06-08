import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/utils/date_formatter.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/chat/domain/chat_provider.dart';
import 'package:frontend/shared/models/response/message_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata chat in tempo reale per una conversazione.
///
/// Messaggi inviati a destra (verde scuro), ricevuti a sinistra (grigio).
/// Timestamp se separati > 5 minuti. Nome mittente nei gruppi.
/// Campo testo con bottone invio. Indicatore connessione in AppBar.
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key, required this.conversazioneId});

  final int conversazioneId;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _textCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void dispose() {
    _textCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _invia() {
    final testo = _textCtrl.text.trim();
    if (testo.isEmpty) return;
    ref.read(chatSendProvider).inviaMessaggio(widget.conversazioneId, testo);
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

  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(chatProvider(widget.conversazioneId));
    final authState = ref.watch(authStateProvider);
    // wsConnectedProvider è un StreamProvider reattivo: si ricostruisce ogni volta
    // che lo stato di connessione cambia, senza dipendere dal rebuild del chatProvider.
    // Leggere direttamente wsService.isConnected non funzionava perché webSocketProvider
    // restituisce sempre lo stesso oggetto: nessun rebuild all'aggiornarsi del flag interno.
    final wsConnessa = ref.watch(wsConnectedProvider).valueOrNull ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Tooltip(
              message: wsConnessa ? 'Connesso' : 'Disconnesso',
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: wsConnessa ? Colors.green : Colors.red,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messagesAsync.when(
              data: (messaggi) {
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) => _scrollToBottom(),
                );
                if (messaggi.isEmpty) {
                  return const Center(
                    child: Text('Nessun messaggio. Inizia la conversazione!'),
                  );
                }
                return ListView.builder(
                  controller: _scrollCtrl,
                  padding: const EdgeInsets.all(8),
                  itemCount: messaggi.length,
                  itemBuilder: (ctx, i) {
                    final msg = messaggi[i];
                    final isMio = msg.mittenteId == authState.userId;
                    final mostraTimestamp = i == 0 ||
                        _diffMinuti(messaggi[i - 1].timestamp, msg.timestamp) >
                            5;
                    return Column(
                      children: [
                        if (mostraTimestamp)
                          _TimestampLabel(timestamp: msg.timestamp),
                        _MessageBubble(
                          messaggio: msg,
                          isMio: isMio,
                        ),
                      ],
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
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error),
                  ),
                ),
              ),
            ),
          ),
          // Input messaggio
          ShadCard(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Scrivi un messaggio...',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 8),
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
      ),
    );
  }

  int _diffMinuti(String ts1, String ts2) {
    try {
      final d1 = DateTime.parse(ts1);
      final d2 = DateTime.parse(ts2);
      return d2.difference(d1).inMinutes.abs();
    } catch (_) {
      return 0;
    }
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.messaggio,
    required this.isMio,
  });

  final MessageResponse messaggio;
  final bool isMio;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMio ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isMio ? AppTheme.chatBubbleSent : AppTheme.chatBubbleReceived,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(isMio ? 12 : 0),
            bottomRight: Radius.circular(isMio ? 0 : 12),
          ),
        ),
        child: Column(
          crossAxisAlignment:
              isMio ? CrossAxisAlignment.end : CrossAxisAlignment.start,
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

class _TimestampLabel extends StatelessWidget {
  const _TimestampLabel({required this.timestamp});
  final String timestamp;

  String _format(String ts) {
    try {
      final dt = DateTime.parse(ts).toLocal();
      final ora = DateTime.now();
      if (dt.day == ora.day && dt.month == ora.month && dt.year == ora.year) {
        return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
      }
      return '${DateFormatter.formatShort(dt)} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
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
