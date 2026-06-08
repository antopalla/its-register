package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.AggiornaStatoIscrizioneRequest;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;

/**
 * Servizio per la gestione delle iscrizioni.
 */
public interface IscrizioneService {

    /**
     * Aggiorna lo stato di un'iscrizione (RITIRATO, TRASFERITO, COMPLETATO).
     *
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'iscrizione non esiste
     */
    IscrizioneEdizioneResponse aggiornaStato(Long iscrizioneId,
                                              AggiornaStatoIscrizioneRequest request);
}
