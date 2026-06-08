import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/websocket/websocket_service.dart';

/// Provider singleton per WebSocketService.
/// Condiviso tra AuthService (connect/disconnect) e ChatViewModel/NotificaViewModel
/// (subscribe/send). Il dispose rilascia il StreamController.
final webSocketProvider = Provider<WebSocketService>((ref) {
  final ws = WebSocketService();
  ref.onDispose(ws.dispose);
  return ws;
});

/// Provider reattivo per lo stato di connessione WebSocket.
///
/// Emette subito il valore corrente di [WebSocketService.isConnected], poi
/// continua a emettere ogni cambiamento via [WebSocketService.connectionState].
/// Usarlo invece di leggere direttamente `ws.isConnected` nei widget:
/// `webSocketProvider` restituisce sempre lo stesso oggetto, quindi Riverpod
/// non triggera rebuild quando `_isConnected` cambia internamente.
final wsConnectedProvider = StreamProvider<bool>((ref) async* {
  final ws = ref.watch(webSocketProvider);
  yield ws.isConnected;
  yield* ws.connectionState;
});
