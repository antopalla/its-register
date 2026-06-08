import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';

/// Singleton per la gestione della connessione WebSocket STOMP.
///
/// Gestisce:
/// - Connessione iniziale con JWT nell'header STOMP CONNECT
/// - Riconnessione esponenziale (1s, 2s, 4s, 8s, ..., max 30s)
/// - Re-subscribe automatico a tutti i canali attivi al reconnect
/// - pendingQueue per messaggi in uscita durante disconnessione
/// - Recovery storico chat al reconnect
///
/// Iniettato come singleton tramite webSocketProvider Riverpod.
class WebSocketService {
  StompClient? _client;
  String? _currentToken;
  bool _isConnected = false;
  int _reconnectAttempts = 0;
  Timer? _reconnectTimer;

  /// Canali attivi con le relative callback: per il re-subscribe automatico.
  final Map<String, void Function(StompFrame)> _activeSubscriptions = {};

  /// Messaggi in uscita accodati quando il client è disconnesso.
  /// Vengono inviati automaticamente al reconnect.
  final Queue<_PendingMessage> _pendingQueue = Queue();

  /// Stream della stato connessione WebSocket: true=connesso, false=disconnesso.
  final StreamController<bool> _connectionController =
      StreamController<bool>.broadcast();
  Stream<bool> get connectionState => _connectionController.stream;
  bool get isConnected => _isConnected;

  /// Stabilisce la connessione STOMP con il JWT fornito.
  ///
  /// Chiamato dall'AuthService dopo un login riuscito o un refresh del token.
  ///
  void connect(String token) {
    debugPrint('[WS] connect — token presente: ${token.isNotEmpty}');
    // Cancella eventuali timer di riconnessione pendenti: evita che un timer
    // residuo scatti e chiami connect() di nuovo mentre questo è già in corso.
    _reconnectTimer?.cancel();
    _currentToken = token;
    _client = StompClient(
      config: StompConfig(
        url: ApiConstants.wsUrl,
        stompConnectHeaders: {'Authorization': 'Bearer $token'},
        webSocketConnectHeaders: {'Authorization': 'Bearer $token'},
        onConnect: _onConnected,
        onDisconnect: _onDisconnected,
        onWebSocketError: (error) {
          debugPrint('[WS] onWebSocketError: $error');
          _isConnected = false;
          _connectionController.add(false);
          _scheduleReconnect();
        },
        onStompError: (frame) {
          debugPrint('[WS] onStompError: ${frame.body}');
          _isConnected = false;
          _connectionController.add(false);
          _scheduleReconnect();
        },
        // Disabilita la riconnessione automatica del client:
        // gestiamo noi il backoff esponenziale
        reconnectDelay: Duration.zero,
      ),
    );
    _client!.activate();
  }

  void _onConnected(StompFrame frame) {
    _isConnected = true;
    _reconnectAttempts = 0;
    debugPrint('[WS] _onConnected — re-subscribing ${_activeSubscriptions.length} destinations, '
        'pending queue: ${_pendingQueue.length}');

    // Re-subscribe prima di notificare i listener: se un listener risponde
    // con un send (es. richiestaStorico), la subscription deve già essere
    // attiva sul server per ricevere la risposta.
    for (final entry in _activeSubscriptions.entries) {
      debugPrint('[WS] re-subscribe: ${entry.key}');
      _client!.subscribe(
        destination: entry.key,
        callback: entry.value,
      );
    }

    // Drain messaggi accodati durante la disconnessione.
    while (_pendingQueue.isNotEmpty) {
      final msg = _pendingQueue.removeFirst();
      debugPrint('[WS] drain pending: ${msg.destination}');
      _client!.send(destination: msg.destination, body: msg.body);
    }

    // Notifica dopo subscribe + drain: i listener che fanno send trovano
    // le subscription già attive e non devono accodarsi.
    _connectionController.add(true);
    debugPrint('[WS] _onConnected — listener notificati');
  }

  void _onDisconnected(StompFrame frame) {
    debugPrint('[WS] _onDisconnected');
    _isConnected = false;
    _connectionController.add(false);
  }

  /// Riconnessione esponenziale: 1s, 2s, 4s, 8s, ..., max 30s.
  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    // Bit shift sinistro: 1 << 0 = 1, 1 << 1 = 2, 1 << 2 = 4, ecc.
    final seconds = (1 << _reconnectAttempts).clamp(1, 30);
    _reconnectAttempts++;

    _reconnectTimer = Timer(Duration(seconds: seconds), () {
      if (_currentToken != null) {
        connect(_currentToken!);
      }
    });
  }

  /// Sottoscrive a un canale STOMP.
  ///
  /// La sottoscrizione viene salvata per il re-subscribe automatico al reconnect.
  /// Usare [ref.onDispose] per chiamare [unsubscribe] al dispose del provider.
  void subscribe(String destination, void Function(StompFrame) callback) {
    debugPrint('[WS] subscribe: $destination  (isConnected=$_isConnected)');
    _activeSubscriptions[destination] = callback;
    if (_isConnected && _client != null) {
      _client!.subscribe(destination: destination, callback: callback);
    }
  }

  /// Rimuove la sottoscrizione a un canale.
  void unsubscribe(String destination) {
    debugPrint('[WS] unsubscribe: $destination');
    _activeSubscriptions.remove(destination);
    // stomp_dart_client gestisce internamente l'unsubscribe
  }

  /// Invia un messaggio JSON al broker STOMP.
  ///
  /// Se il client è disconnesso, il messaggio viene accodato in pendingQueue
  /// e inviato automaticamente al prossimo reconnect.
  void send(String destination, Map<String, dynamic> body) {
    final bodyJson = jsonEncode(body);
    debugPrint('[WS] send: $destination  (isConnected=$_isConnected)  body=$bodyJson');
    if (_isConnected && _client != null) {
      _client!.send(destination: destination, body: bodyJson);
    } else {
      debugPrint('[WS] send: WS disconnesso — accodato in pendingQueue');
      _pendingQueue.add(_PendingMessage(destination, bodyJson));
    }
  }

  /// Richiede lo storico della conversazione a partire dall'ultimo messaggio noto.
  ///
  /// Il server risponde su /user/queue/storico con i messaggi successivi.
  /// Se [ultimoMessaggioId] è null il campo viene omesso dal body JSON: il backend
  /// lo deserializza come Long null e usa il path del caricamento iniziale (findTop50).
  /// Inviare 0 invece di null forzava erroneamente il path incrementale (id > 0).
  void requestStorico({
    required int conversazioneId,
    int? ultimoMessaggioId,
  }) {
    final body = <String, dynamic>{'conversazioneId': conversazioneId};
    if (ultimoMessaggioId != null) body['ultimoMessaggioId'] = ultimoMessaggioId;
    send(ApiConstants.wsChatStorico, body);
  }

  /// Disconnette e pulisce tutte le risorse.
  ///
  /// Chiamato da AuthService.logout(). Libera subscriptions, pending queue,
  /// token e timer di riconnessione. Il successivo connect() partirà da zero
  /// senza residui della sessione precedente.
  void disconnect() {
    _reconnectTimer?.cancel();
    _activeSubscriptions.clear();
    _pendingQueue.clear();
    _currentToken = null;
    _isConnected = false;
    _reconnectAttempts = 0;
    _client?.deactivate();
    _connectionController.add(false);
  }

  /// Rilascia il StreamController. Chiamato dal provider al dispose.
  void dispose() {
    disconnect();
    _connectionController.close();
  }
}

/// Messaggio in attesa di invio durante disconnessione WebSocket.
class _PendingMessage {
  final String destination;
  final String body;

  const _PendingMessage(this.destination, this.body);
}
