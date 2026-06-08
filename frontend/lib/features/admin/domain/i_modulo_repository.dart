import 'package:frontend/shared/models/request/modulo_request.dart';
import 'package:frontend/shared/models/response/gate_valutazione_response.dart';
import 'package:frontend/shared/models/response/modulo_response.dart';
import 'package:frontend/shared/models/response/valutazione_aula_preview_response.dart';

/// Contratto per la gestione dei moduli didattici.
/// Usato da Admin (CRUD) e Docente (generazione documenti di chiusura).
abstract class IModuloRepository {
  /// Restituisce la lista di tutti i moduli didattici.
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<ModuloResponse>> ottieni();

  /// Crea un nuovo modulo didattico.
  ///
  /// [request] deve contenere titolo, ore e ID docente validi.
  Future<ModuloResponse> crea(ModuloRequest request);

  /// Aggiorna i dati di un modulo esistente.
  ///
  /// [id] è l'identificativo del modulo.
  /// Lancia [NotFoundError] se il modulo non esiste.
  Future<ModuloResponse> aggiorna(int id, ModuloRequest request);

  /// Elimina un modulo per [id].
  Future<void> elimina(int id);

  /// Genera il documento di chiusura del modulo (Template Method backend).
  ///
  /// [tipo] = 'DICHIARAZIONE' | 'PROGRAMMA_DIDATTICO' | 'VALUTAZIONE_AULA'.
  /// [edizioneId] serve al backend per ancorare la lista studenti all'edizione corretta.
  /// Restituisce il contenuto del documento come byte array.
  Future<List<int>> generaDocumentoChiusura(int id, String tipo, int edizioneId);

  /// Chiama GET /api/moduli/{moduloId}/valutazione-gate?edizioneId={edizioneId}.
  /// Restituisce il gate di completamento ore per la scheda valutazione studente.
  Future<GateValutazioneResponse> ottieniGateValutazione(int moduloId, int edizioneId);

  /// Chiama GET /api/moduli/{moduloId}/valutazione-aula-preview?edizioneId={edizioneId}.
  /// Restituisce l'anteprima della scheda valutazione aula con rows e riepilogo.
  Future<ValutazioneAulaPreviewResponse> ottieniAnteprimaAula(int moduloId, int edizioneId);

  /// Chiama GET /api/moduli/{moduloId}/scheda-studente-pdf?edizioneId={edizioneId}&studenteId={studenteId}.
  /// Restituisce il PDF della scheda di valutazione per un singolo studente come byte array.
  Future<List<int>> generaSchedaStudentePdf(int moduloId, int edizioneId, int studenteId);
}
