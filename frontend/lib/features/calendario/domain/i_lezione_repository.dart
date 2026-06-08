import 'package:frontend/shared/models/request/firma_lezione_request.dart';
import 'package:frontend/shared/models/request/lezione_request.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';

/// Contratto per la gestione delle lezioni.
/// Lettura: tutti gli utenti autenticati. Scrittura: Admin/Tutor. Firma: Tutor.
abstract class ILezioneRepository {
  /// Restituisce le lezioni dell'edizione [edizioneId].
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<LezioneResponse>> ottieniPerEdizione(int edizioneId);

  /// Restituisce le lezioni per l'utente corrente (STUDENTE o DOCENTE).
  Future<List<LezioneResponse>> ottieniMie();

  /// Crea una nuova lezione.
  ///
  /// [request] deve contenere data, ora e ID modulo validi.
  Future<LezioneResponse> crea(LezioneRequest request);

  /// Aggiorna i dati di una lezione esistente.
  ///
  /// [id] è l'identificativo della lezione.
  /// Lancia [NotFoundError] se la lezione non esiste.
  Future<LezioneResponse> aggiorna(int id, LezioneRequest request);

  /// Aggiorna argomento e opzionalmente esercizi della lezione [id]: DOCENTE.
  /// Lancia [ForbiddenError] se il chiamante non è il docente assegnato alla lezione.
  Future<LezioneResponse> aggiornaArgomento(int id, String argomento, String? esercizi);

  /// Elimina una lezione per [id].
  Future<void> elimina(int id);

  /// Avvia la lezione: transizione PIANIFICATA a IN_CORSO (solo Tutor).
  Future<LezioneResponse> avvia(int id);

  /// Firma la lezione con le assenze: transizione IN_CORSO a COMPLETATA (solo Tutor).
  ///
  /// [request] deve contenere la lista degli studenti assenti.
  Future<LezioneResponse> firma(int id, FirmaLezioneRequest request);
}
