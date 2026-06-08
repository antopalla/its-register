import 'package:frontend/shared/models/response/notifica_response.dart';

/// Contratto per la gestione delle notifiche.
/// Le notifiche arrivano anche via WebSocket (push); questo repository
/// è usato per il fallback REST e per segnare come lette.
abstract class INotificaRepository {
  /// Restituisce le notifiche dell'utente corrente (non lette prima, poi lette).
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<NotificaResponse>> ottieni();

  /// Segna la notifica [id] come letta e restituisce l'entità aggiornata.
  Future<NotificaResponse> segnaComeLetta(int id);
}
