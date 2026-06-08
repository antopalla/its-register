import 'package:frontend/shared/models/request/azienda_request.dart';
import 'package:frontend/shared/models/response/azienda_detail_response.dart';
import 'package:frontend/shared/models/response/azienda_response.dart';

/// Contratto per la gestione delle aziende partner (solo Admin).
abstract class IAziendaRepository {
  /// Restituisce la lista di tutte le aziende partner.
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<AziendaResponse>> ottieni();

  /// Restituisce il dettaglio di un'azienda con tutor aziendali e stage.
  ///
  /// Lancia [NotFoundError] se l'azienda non esiste.
  Future<AziendaDetailResponse> ottieniDettaglio(int id);

  /// Crea una nuova azienda partner.
  ///
  /// [request] deve contenere ragione sociale e partita IVA validi.
  Future<AziendaResponse> crea(AziendaRequest request);

  /// Aggiorna i dati di un'azienda esistente.
  ///
  /// [id] è l'identificativo dell'azienda.
  /// Lancia [NotFoundError] se l'azienda non esiste.
  Future<AziendaResponse> aggiorna(int id, AziendaRequest request);

  /// Elimina un'azienda per [id].
  Future<void> elimina(int id);
}
