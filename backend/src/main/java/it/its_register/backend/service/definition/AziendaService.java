package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.AziendaRequest;
import it.its_register.backend.dto.response.AziendaDetailResponse;
import it.its_register.backend.dto.response.AziendaResponse;

import java.util.List;

/**
 * Servizio per la gestione delle aziende ospitanti.
 */
public interface AziendaService {

    /**
     * Restituisce tutte le aziende ospitanti registrate.
     *
     * @return lista completa delle aziende
     */
    List<AziendaResponse> ottieniTutte();

    /**
     * Restituisce il dettaglio di un'azienda con tutor aziendali e stage attivi.
     *
     * @param id l'ID dell'azienda
     * @return il DTO di dettaglio
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'azienda non esiste
     */
    AziendaDetailResponse ottieniDettaglio(Long id);

    /**
     * Crea una nuova azienda ospitante.
     *
     * @param request i dati dell'azienda (ragioneSociale, partitaIva, ...)
     * @return il DTO dell'azienda creata
     * @throws it.its_register.backend.exception.ConflictException se la partita IVA è già presente
     */
    AziendaResponse crea(AziendaRequest request);

    /**
     * Aggiorna i dati di un'azienda ospitante.
     *
     * @param id      l'ID dell'azienda
     * @param request i nuovi dati
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'azienda non esiste
     */
    AziendaResponse aggiorna(Long id, AziendaRequest request);

    /**
     * Elimina un'azienda ospitante.
     *
     * @param id l'ID dell'azienda da eliminare
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'azienda non esiste
     */
    void elimina(Long id);
}
