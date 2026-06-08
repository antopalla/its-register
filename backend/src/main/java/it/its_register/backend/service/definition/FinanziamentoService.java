package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.FinanziamentoRequest;
import it.its_register.backend.dto.response.FinanziamentoResponse;

import java.util.List;

/**
 * Servizio per la gestione dei finanziamenti.
 */
public interface FinanziamentoService {

    /**
     * Restituisce tutti i finanziamenti registrati.
     *
     * @return lista completa dei finanziamenti
     */
    List<FinanziamentoResponse> ottieniTutti();

    /**
     * Crea un nuovo finanziamento.
     *
     * @param request i dati del finanziamento (codiceBando, descrizione, importo)
     * @return il DTO del finanziamento creato
     * @throws it.its_register.backend.exception.ConflictException se il codice bando è già presente
     */
    FinanziamentoResponse crea(FinanziamentoRequest request);

    /**
     * Aggiorna i dati di un finanziamento.
     *
     * @param id      l'ID del finanziamento
     * @param request i nuovi dati
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il finanziamento non esiste
     */
    FinanziamentoResponse aggiorna(Long id, FinanziamentoRequest request);

    /**
     * Elimina un finanziamento.
     *
     * @param id l'ID del finanziamento da eliminare
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il finanziamento non esiste
     */
    void elimina(Long id);
}
