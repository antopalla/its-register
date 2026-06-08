import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/chat/domain/chat_repository_providers.dart';
import 'package:frontend/features/chat/domain/i_chat_repository.dart';
import 'package:frontend/shared/models/response/message_response.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';

/// StreamProvider.family per i messaggi di una conversazione.
///
/// ## Strategia storico iniziale: @SubscribeMapping (no race condition)
///
/// Il vecchio approccio usava:
///   1. subscribe(/user/queue/storico)
///   2. send(/app/chat.storico)   (SEND separato)
///
/// Il problema: Spring processa SUBSCRIBE e SEND su thread diversi
/// (clientInboundChannel ThreadPoolExecutor). La risposta storico veniva
/// inviata a /user/queue/storico PRIMA che la subscription fosse registrata
/// consegnata a nessuno, spinner infinito (outboundChannel tasks=1).
///
/// La fix definitiva: il backend espone @SubscribeMapping("/chat/storico/{id}").
/// Il client si sottoscrive a /app/chat/storico/{id}; Spring genera la risposta
/// DURANTE lo stesso processing del frame SUBSCRIBE, bypassando il broker.
/// Zero race condition: la subscription esiste per definizione quando la
/// risposta viene inviata, perché sono la stessa operazione.
///
/// ## Storico incrementale al reconnect
///
/// Alla riconnessione, _onConnected ri-sottoscrive /app/chat/storico/{id}
/// @SubscribeMapping ri-invia gli ultimi 50 messaggi (deduplicati da seenIds).
/// Il reconnect listener invia anche una richiesta SEND incrementale su
/// /app/chat.storico per i messaggi successivi all'ultimo noto.
final chatProvider =
    StreamProvider.family<List<MessageResponse>, int>((ref, conversazioneId) async* {
  ref.watch(authStateProvider.select((s) => s.userId));

  final ws = ref.watch(webSocketProvider);
  final chatRepo = ref.watch(chatRepositoryProvider);

  debugPrint('[chatProvider] init: conv=$conversazioneId  ws.isConnected=${ws.isConnected}');

  final controller = StreamController<List<MessageResponse>>();
  final messaggi = <MessageResponse>[];
  final seenIds = <int>{};
  int? lastMessageId;
  bool wsWasConnected = ws.isConnected;

  // Helper: aggiunge messaggio se non già presente (deduplication).
  void aggiungi(MessageResponse msg) {
    if (seenIds.add(msg.id)) {
      messaggi.add(msg);
      if (lastMessageId == null || msg.id > lastMessageId!) {
        lastMessageId = msg.id;
      }
    }
  }

  // Parser comune per StoricoResponse JSON: usato da entrambe le subscription.
  void handleStoricoFrame(StompFrame frame) {
    debugPrint('[chatProvider] frame ricevuto su ${frame.headers['destination']} '
        '— body null: ${frame.body == null}');
    if (frame.body == null) return;
    try {
      final data = jsonDecode(frame.body!) as Map<String, dynamic>;
      final lista = data['messaggi'] as List? ?? [];
      debugPrint('[chatProvider] storico: ${lista.length} messaggi nel payload');
      for (final m in lista) {
        aggiungi(MessageResponse.fromJson(m as Map<String, dynamic>));
      }
      messaggi.sort((a, b) => a.id.compareTo(b.id));
      debugPrint('[chatProvider] aggiunti — totale in lista: ${messaggi.length}');
      controller.add(List.from(messaggi));
    } catch (e, st) {
      debugPrint('[chatProvider] PARSE ERROR: $e\n$st');
    }
  }

  // ── 1. Subscription @SubscribeMapping: carico iniziale storico ────────────
  // Il server risponde DURANTE il processing del SUBSCRIBE stesso.
  // Nessuna race condition possibile.
  final storicoInitDest = ApiConstants.wsStoricoIniziale(conversazioneId);
  debugPrint('[chatProvider] subscribe @SubscribeMapping: $storicoInitDest');
  ws.subscribe(storicoInitDest, handleStoricoFrame);

  // ── 2. Subscription /user/queue/storico: storico incrementale reconnect ───
  debugPrint('[chatProvider] subscribe queue storico: ${ApiConstants.wsQueueStorico}');
  ws.subscribe(ApiConstants.wsQueueStorico, handleStoricoFrame);

  // ── 3. Subscription live: nuovi messaggi broadcast ────────────────────────
  final topicDest = '${ApiConstants.wsTopicChat}/$conversazioneId';
  debugPrint('[chatProvider] subscribe topic: $topicDest');
  ws.subscribe(topicDest, (frame) {
    if (frame.body == null) return;
    try {
      final msg = MessageResponse.fromJson(
        jsonDecode(frame.body!) as Map<String, dynamic>,
      );
      debugPrint('[chatProvider] nuovo messaggio live: id=${msg.id}');
      aggiungi(msg);
      controller.add(List.from(messaggi));
    } catch (e) {
      debugPrint('[chatProvider] live parse error: $e');
    }
  });

  // ── 4. Reconnect: storico incrementale per i messaggi persi ──────────────
  // Al reconnect, _onConnected ri-sottoscrive /app/chat/storico/{id}; il
  // @SubscribeMapping invia già gli ultimi 50 msg. Inviamo anche una richiesta
  // incrementale per coprire i messaggi dopo l'ultimo noto (se c'è scarto).
  final connSub = ws.connectionState.listen((connected) {
    debugPrint('[chatProvider] connectionState: connected=$connected  wasConnected=$wsWasConnected');
    if (connected && !wsWasConnected) {
      debugPrint('[chatProvider] reconnect — richiedo incrementale da lastMessageId=$lastMessageId');
      chatRepo.richiestaStorico(conversazioneId, lastMessageId);
    }
    wsWasConnected = connected;
  });

  ref.onDispose(() {
    debugPrint('[chatProvider] dispose: conv=$conversazioneId');
    connSub.cancel();
    ws.unsubscribe(storicoInitDest);
    ws.unsubscribe(ApiConstants.wsQueueStorico);
    ws.unsubscribe(topicDest);
    controller.close();
  });

  yield* controller.stream;
});

/// Provider per l'invio di messaggi chat (accede al chatRepo via ref).
final chatSendProvider = Provider<IChatRepository>((ref) {
  return ref.watch(chatRepositoryProvider);
});
