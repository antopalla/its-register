/// Contratto per le operazioni di chat real-time via WebSocket STOMP.
///
/// A differenza degli altri repository che usano HTTP/Dio,
/// questa interfaccia è implementata con WebSocketService.
abstract class IChatRepository {
  /// Invia un messaggio nella conversazione [conversazioneId] via STOMP.
  ///
  /// Pubblica su /app/chat.send. Non restituisce conferma sincrona:
  /// la risposta arriva via callback sulla coda /topic/conversazione/{id}.
  void inviaMessaggio(int conversazioneId, String testo);

  /// Richiede lo storico dei messaggi successivi all'ultimo noto.
  ///
  /// [ultimoMessaggioId] null indica la prima richiesta (nessun messaggio noto).
  /// La risposta arriva via callback su /user/queue/storico.
  void richiestaStorico(int conversazioneId, int? ultimoMessaggioId);
}
