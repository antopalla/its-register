package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.VotoRequest;
import it.its_register.backend.dto.response.VotoResponse;

import java.util.List;

/**
 * Servizio per la gestione dei voti.
 */
public interface VotoService {

    /**
     * Inserisce un voto e pubblica VotoPubblicatoEvent.
     *
     * @param request i dati del voto (studenteId, moduloId, tipo, valore)
     * @return il DTO del voto creato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se studente o modulo non esistono
     */
    VotoResponse inserisci(VotoRequest request);

    /**
     * Restituisce tutti i voti di uno studente.
     *
     * @param studenteId l'ID dello studente
     * @return lista dei voti, sia IN_ITINERE che FINALE
     */
    List<VotoResponse> ottieniPerStudente(Long studenteId);
}
