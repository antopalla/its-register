import 'package:frontend/shared/models/request/aggiorna_ore_request.dart';
import 'package:frontend/shared/models/request/aggiorna_stato_iscrizione_request.dart';
import 'package:frontend/shared/models/request/docente_modulo_request.dart';
import 'package:frontend/shared/models/request/edizione_request.dart';
import 'package:frontend/shared/models/request/iscrizione_request.dart';
import 'package:frontend/shared/models/response/docente_con_totale_ore_response.dart';
import 'package:frontend/shared/models/response/docente_modulo_response.dart';
import 'package:frontend/shared/models/response/edizione_response.dart';
import 'package:frontend/shared/models/response/iscrizione_edizione_response.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';

/// Contratto per la gestione delle edizioni del corso (solo Admin).
/// Include la gestione delle iscrizioni e delle associazioni docente-modulo.
abstract class IEdizioneRepository {
  /// Restituisce la lista di tutte le edizioni del corso.
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<EdizioneResponse>> ottieni();

  /// Crea una nuova edizione del corso.
  ///
  /// [request] deve contenere anno, titolo e date di inizio/fine validi.
  Future<EdizioneResponse> crea(EdizioneRequest request);

  /// Aggiorna i dati di un'edizione esistente.
  ///
  /// [id] è l'identificativo dell'edizione.
  /// Lancia [NotFoundError] se l'edizione non esiste.
  Future<EdizioneResponse> aggiorna(int id, EdizioneRequest request);

  /// Elimina un'edizione per [id].
  Future<void> elimina(int id);

  /// Iscrive uno studente all'edizione [edizioneId].
  ///
  /// [request] deve contenere l'ID dello studente da iscrivere.
  Future<IscrizioneEdizioneResponse> iscriviStudente(
    int edizioneId,
    IscrizioneRequest request,
  );

  /// Associa un docente a un modulo nell'edizione [edizioneId].
  ///
  /// [request] deve contenere gli ID del docente e del modulo.
  Future<DocenteModuloResponse> aggiungiDocenteModulo(
    int edizioneId,
    DocenteModuloRequest request,
  );

  /// Aggiorna lo stato di un'iscrizione per [iscrizioneId].
  ///
  /// [request] deve contenere il nuovo stato (es. ATTIVA, RITIRATA).
  Future<IscrizioneEdizioneResponse> aggiornaStatoIscrizione(
    int iscrizioneId,
    AggiornaStatoIscrizioneRequest request,
  );

  /// Restituisce i moduli associati all'edizione [edizioneId].
  Future<List<ModuloResponse>> ottieniModuli(int edizioneId);

  /// Restituisce le iscrizioni dell'edizione [edizioneId].
  Future<List<IscrizioneEdizioneResponse>> ottieniIscrizioni(int edizioneId);

  /// Restituisce le assegnazioni docente-modulo dell'edizione [edizioneId].
  /// Usato nel tab Panoramica della schermata dettaglio edizione.
  Future<List<DocenteModuloResponse>> ottieniAssignments(int edizioneId);

  /// Aggiorna le ore assegnate per l'assegnazione [assignmentId] nell'edizione [edizioneId].
  ///
  /// Lancia [ValidationError] se oreAssegnate non è nel range 1-999.
  Future<DocenteModuloResponse> aggiornaOreAssegnate(
    int edizioneId,
    int assignmentId,
    AggiornaOreRequest request,
  );

  /// Restituisce gli studenti iscritti attivamente all'edizione [edizioneId].
  /// Usato nel tab Studenti della schermata dettaglio edizione.
  Future<List<UtenteResponse>> ottieniStudentiEdizione(int edizioneId);

  /// Restituisce i docenti assegnati all'edizione [edizioneId] con il totale ore.
  /// Usato nel tab Docenti della schermata dettaglio edizione.
  Future<List<DocenteConTotaleOreResponse>> ottieniDocentiConOre(int edizioneId);
}
