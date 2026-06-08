import 'package:file_picker/file_picker.dart';
import 'package:frontend/shared/models/request/utente_request.dart';
import 'package:frontend/shared/models/response/credenzial_download_response.dart';
import 'package:frontend/shared/models/response/import_result_response.dart';
import 'package:frontend/shared/models/response/utente_response.dart';

/// Contratto per la gestione degli utenti (solo Admin).
abstract class IUtenteRepository {
  /// Restituisce la lista di tutti gli utenti del sistema (inclusi disattivati).
  ///
  /// Richiede ROLE_ADMIN. Lancia [NetworkError] se il server non risponde.
  Future<List<UtenteResponse>> ottieni();

  /// Restituisce la lista degli utenti attivi.
  ///
  /// Accessibile a ROLE_ADMIN e ROLE_TUTOR. Lancia [NetworkError] se il server non risponde.
  Future<List<UtenteResponse>> otteniAttivi();

  /// Crea un nuovo utente e restituisce le credenziali generate.
  ///
  /// [request] deve contenere username e ruolo validi.
  /// Lancia [ConflictError] se lo username è già esistente.
  Future<CredenzialDownloadResponse> crea(UtenteRequest request);

  /// Aggiorna i dati di un utente esistente.
  ///
  /// [id] è l'identificativo dell'utente.
  /// Lancia [NotFoundError] se l'utente non esiste.
  Future<UtenteResponse> aggiorna(int id, UtenteRequest request);

  /// Disattiva (soft-delete) un utente per [id].
  Future<void> elimina(int id);

  /// Importa utenti da file CSV/XLSX.
  ///
  /// [edizioneId] obbligatorio per Elenco Partecipanti, ignorato per Elenco Personale.
  Future<ImportResultResponse> importa(PlatformFile file, int? edizioneId);

  /// Scarica il file ZIP credenziali per un job di import tramite [zipUrl] relativo.
  ///
  /// [zipUrl] è il path relativo restituito dal backend (es. "/api/users/import/zip/abc123").
  Future<List<int>> scaricaZipImport(String zipUrl);

  /// Scarica il file credenziali dell'utente [id] come byte array.
  Future<List<int>> scaricaCredenziali(int id);

  /// Genera nuove credenziali per l'utente [id] e le restituisce.
  Future<CredenzialDownloadResponse> resetPassword(int id);
}
