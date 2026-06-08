package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.PresenzaStageRequest;
import it.its_register.backend.dto.request.StageRequest;
import it.its_register.backend.dto.request.AggiornaStageRequest;
import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.dto.response.PresenzaStageResponse;
import it.its_register.backend.dto.response.StageDetailResponse;
import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.dto.response.TutorAzDashboardResponse;
import it.its_register.backend.model.StatoStage;

import java.util.List;

/**
 * Servizio per la gestione degli stage.
 */
public interface StageService {

    /**
     * Crea un nuovo stage per lo studente indicato, assegnando il tutor aziendale.
     *
     * @param request i dati dello stage (studenteId, aziendaId, tutorAziendaleId, date)
     * @return il DTO dello stage creato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se studente, azienda o tutor non esistono
     * @throws it.its_register.backend.exception.ValidationException se lo studente non è iscritto al secondo anno
     */
    StageResponse crea(StageRequest request);

    /**
     * Aggiorna i dettagli di uno stage: dataInizio, dataFine, oreTotali, tutorAziendaleId.
     * Non permette il cambio di studente o azienda.
     *
     * @param stageId l'ID dello stage
     * @param request i nuovi dati (date, ore, tutor)
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se lo stage o il tutor non esistono
     */
    StageResponse aggiorna(Long stageId, AggiornaStageRequest request);

    /**
     * Aggiorna lo stato di uno stage (ATTIVO → COMPLETATO o INTERROTTO).
     *
     * @param stageId    l'ID dello stage
     * @param nuovoStato il nuovo stato da impostare
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se lo stage non esiste
     */
    StageResponse aggiornaStato(Long stageId, StatoStage nuovoStato);

    /**
     * Firma una presenza giornaliera da parte del tutor aziendale.
     *
     * @param stageId l'ID dello stage
     * @param request i dati della presenza (data, orarioInizio, orarioFine)
     * @return il DTO della presenza firmata
     * @throws it.its_register.backend.exception.ResourceNotFoundException se lo stage non esiste
     */
    FirmaPresenzaStageResponse firmaPresenza(Long stageId, PresenzaStageRequest request);

    /**
     * Restituisce tutte le presenze registrate per uno stage, ordinate per data decrescente.
     *
     * @param stageId l'ID dello stage
     * @return lista delle presenze
     */
    List<PresenzaStageResponse> ottieniPresenze(Long stageId);

    /**
     * Restituisce tutti gli stage di uno studente.
     *
     * @param studenteId l'ID dello studente
     * @return lista degli stage associati allo studente
     */
    List<StageResponse> ottieniPerStudente(Long studenteId);

    /**
     * Restituisce gli stage visibili all'utente corrente.
     * - TUTOR_AZ: stage dove è tutor aziendale
     * - STUDENTE: stage dove è studente
     * - ADMIN: tutti gli stage
     */
    List<StageResponse> ottieniMiei();

    /**
     * Restituisce i contatori operativi della dashboard Tutor Aziendale.
     *
     * @return contatori calcolati server-side
     */
    TutorAzDashboardResponse ottieniDashboardTutorAziendale();

    /**
     * Restituisce il dettaglio di uno stage assegnato al tutor aziendale corrente.
     *
     * @param stageId l'ID dello stage
     * @return dettaglio con contatori e ultima attivita
     */
    StageDetailResponse ottieniDettaglioTutorAziendale(Long stageId);

    /**
     * Elimina uno stage. Rimuove lo studente dalla chat stage del TUTOR_AZ.
     * Se rimane solo il TUTOR_AZ nel gruppo, elimina l'intera conversazione in cascade.
     *
     * @param stageId l'ID dello stage da eliminare
     * @throws it.its_register.backend.exception.ResourceNotFoundException se lo stage non esiste
     */
    void elimina(Long stageId);
}
