import 'package:frontend/shared/models/request/conversazione_request.dart';
import 'package:frontend/shared/models/request/partecipante_request.dart';
import 'package:frontend/shared/models/response/conversazione_response.dart';

/// Contratto per la gestione delle conversazioni chat via REST.
abstract class IConversazioneRepository {
  /// Restituisce la lista delle conversazioni dell'utente corrente.
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<ConversazioneResponse>> ottieni();

  /// Crea una nuova conversazione (diretta o di gruppo).
  ///
  /// [request] deve contenere il tipo e i partecipanti iniziali.
  Future<ConversazioneResponse> crea(ConversazioneRequest request);

  /// Aggiunge un partecipante alla conversazione [id].
  ///
  /// [request] deve contenere l'ID dell'utente da aggiungere.
  Future<ConversazioneResponse> aggiungiPartecipante(
    int id,
    PartecipanteRequest request,
  );

  /// Elimina una conversazione DIRETTA.
  ///
  /// Solo i partecipanti possono eliminarla. Le conversazioni GRUPPO
  /// non sono eliminabili (il backend risponde 400).
  Future<void> elimina(int id);
}
