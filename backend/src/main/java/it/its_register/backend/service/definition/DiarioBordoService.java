package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.DiarioBordoRequest;
import it.its_register.backend.dto.request.ValidaDiarioBordoRequest;
import it.its_register.backend.dto.response.DiarioBordoResponse;
import it.its_register.backend.dto.response.TutorAzDiarioEntryResponse;

import java.util.List;

/**
 * Servizio per il diario di bordo degli studenti in stage.
 */
public interface DiarioBordoService {

    /**
     * Inserisce una voce nel diario (solo studenti di anno 2 con stage attivo).
     *
     * @param stageId l'ID dello stage a cui appartiene il diario
     * @param request i dati della voce (testo, attività, data)
     * @return il DTO della voce creata
     * @throws it.its_register.backend.exception.ForbiddenException se lo studente non ha uno stage attivo
     */
    DiarioBordoResponse crea(Long stageId, DiarioBordoRequest request);

    /**
     * Restituisce tutte le voci del diario di bordo per uno stage.
     *
     * @param stageId l'ID dello stage
     * @return lista delle voci del diario
     */
    List<DiarioBordoResponse> ottieniPerStage(Long stageId);

    /**
     * Restituisce le voci del diario di uno stage per il tutor aziendale assegnato.
     * Le voci in attesa di validazione devono comparire per prime.
     *
     * @param stageId l'ID dello stage
     * @return lista tutor-oriented
     */
    List<TutorAzDiarioEntryResponse> ottieniPerStageTutorAziendale(Long stageId);

    /**
     * Valida una voce del diario — solo il tutor aziendale assegnato allo stage.
     * Pubblica DiarioBordoValidatoEvent.
     */
    DiarioBordoResponse valida(Long diarioBordoId, ValidaDiarioBordoRequest request);
}
