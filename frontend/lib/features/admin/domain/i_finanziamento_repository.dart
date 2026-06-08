import 'package:frontend/shared/models/request/finanziamento_request.dart';
import 'package:frontend/shared/models/response/finanziamento_response.dart';

/// Contratto per la gestione dei finanziamenti (solo Admin).
abstract class IFinanziamentoRepository {
  /// Restituisce la lista di tutti i finanziamenti.
  ///
  /// Lancia [NetworkError] se il server non risponde.
  Future<List<FinanziamentoResponse>> ottieni();

  /// Crea un nuovo finanziamento.
  ///
  /// [request] deve contenere ente erogatore e importo validi.
  Future<FinanziamentoResponse> crea(FinanziamentoRequest request);

  /// Aggiorna i dati di un finanziamento esistente.
  ///
  /// [id] è l'identificativo del finanziamento.
  /// Lancia [NotFoundError] se il finanziamento non esiste.
  Future<FinanziamentoResponse> aggiorna(int id, FinanziamentoRequest request);

  /// Elimina un finanziamento per [id].
  Future<void> elimina(int id);
}
