import 'package:frontend/shared/models/request/circolare_request.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';

/// Contratto per la gestione delle circolari.
abstract class ICircolareRepository {
  /// Restituisce tutte le circolari visibili all'utente corrente.
  ///
  /// Il backend filtra in base al ruolo. Lancia [NetworkError] se non risponde.
  Future<List<CircolareResponse>> ottieni();

  /// Pubblica una nuova circolare (Admin/Tutor).
  ///
  /// [request] deve contenere titolo, testo e destinatari validi.
  Future<CircolareResponse> pubblica(CircolareRequest request);
}
