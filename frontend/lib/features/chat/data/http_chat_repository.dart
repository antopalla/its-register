import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/core/websocket/websocket_service.dart';
import 'package:frontend/features/chat/domain/i_chat_repository.dart';

/// Implementazione STOMP del repository chat real-time.
///
/// A differenza degli altri repository HTTP, usa WebSocketService
/// per comunicare via STOMP. Non estende BaseRepository (nessun Dio necessario).
class HttpChatRepository implements IChatRepository {
  final WebSocketService _webSocket;

  HttpChatRepository(this._webSocket);

  /// Pubblica su /app/chat.send via STOMP (non HTTP).
  @override
  void inviaMessaggio(int conversazioneId, String testo) {
    _webSocket.send(ApiConstants.wsChatSend, {
      'conversazioneId': conversazioneId,
      'testo': testo,
    });
  }

  /// Invia richiesta STOMP; risposta su /user/queue/storico.
  @override
  void richiestaStorico(int conversazioneId, int? ultimoMessaggioId) {
    _webSocket.requestStorico(
      conversazioneId: conversazioneId,
      ultimoMessaggioId: ultimoMessaggioId,
    );
  }
}
