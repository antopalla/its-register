import 'package:frontend/shared/models/request/aggiorna_stage_request.dart';
import 'package:frontend/shared/models/request/presenza_stage_request.dart';
import 'package:frontend/shared/models/request/stage_request.dart';
import 'package:frontend/shared/models/response/presenza_stage_response.dart';
import 'package:frontend/shared/models/response/stage_detail_response.dart';
import 'package:frontend/shared/models/response/stage_response.dart';
import 'package:frontend/shared/models/response/tutor_az_dashboard_response.dart';

/// Contratto per la gestione degli stage aziendali.
abstract class IStageRepository {
  /// Crea un nuovo stage per uno studente presso un'azienda.
  ///
  /// [request] deve contenere ID studente, ID azienda e date validi.
  Future<StageResponse> crea(StageRequest request);

  /// Aggiorna i dettagli di uno stage: date, ore, tutor aziendale.
  ///
  /// [id] è l'ID dello stage.
  /// [request] contiene dataInizio, dataFine, oreTotali, tutorAziendaleId.
  Future<StageResponse> aggiorna(int id, AggiornaStageRequest request);

  /// Elimina uno stage per [id] (ADMIN only).
  ///
  /// Lancia [NotFoundError] se lo stage non esiste.
  Future<void> elimina(int id);

  /// Cambia lo stato dello stage [id]: da ATTIVO a COMPLETATO o INTERROTTO.
  ///
  /// [nuovoStato] deve essere 'COMPLETATO' o 'INTERROTTO'.
  Future<StageResponse> aggiornaStato(int id, String nuovoStato);

  /// Registra le presenze giornaliere dello stage [stageId] (TutorAziendale).
  ///
  /// [request] deve contenere data e ore di presenza.
  Future<PresenzaStageResponse> registraPresenza(
    int stageId,
    PresenzaStageRequest request,
  );

  /// Restituisce gli stage visibili all'utente corrente.
  Future<List<StageResponse>> ottieniMiei();

  /// Restituisce i contatori dashboard del Tutor Aziendale.
  Future<TutorAzDashboardResponse> ottieniDashboardTutorAziendale();

  /// Restituisce il dettaglio backend-driven di uno stage per il Tutor Aziendale.
  Future<StageDetailResponse> ottieniDettaglio(int id);

  /// Restituisce tutte le presenze registrate per uno stage (ordinate per data decrescente).
  Future<List<PresenzaStageResponse>> ottieniPresenze(int stageId);
}
