import 'package:frontend/shared/models/request/voto_request.dart';
import 'package:frontend/shared/models/response/voto_response.dart';

/// Contratto per la gestione dei voti (Docente: inserimento; Admin/Tutor: lettura).
abstract class IVotoRepository {
  /// Inserisce un voto per uno studente in un modulo.
  ///
  /// [request] deve contenere ID studente, ID modulo e valore del voto.
  Future<VotoResponse> inserisci(VotoRequest request);

  /// Restituisce la lista dei voti dello studente [studenteId].
  Future<List<VotoResponse>> ottieniPerStudente(int studenteId);
}
