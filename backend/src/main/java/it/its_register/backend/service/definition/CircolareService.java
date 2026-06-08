package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.CircolareRequest;
import it.its_register.backend.dto.response.CircolareResponse;

import java.util.List;

/**
 * Servizio per la gestione delle circolari.
 */
public interface CircolareService {

    /**
     * Pubblica una circolare, risolve i destinatari e pubblica CircolarePublicataEvent.
     *
     * @param request i dati della circolare (titolo, contenuto, tipoDestinatario, filtro)
     * @return il DTO della circolare pubblicata
     */
    CircolareResponse pubblica(CircolareRequest request);

    /**
     * Restituisce le circolari visibili all'utente corrente.
     * Tutti i ruoli vedono le circolari dirette a loro; ADMIN vede tutte.
     *
     * @return lista di circolari visibili all'utente autenticato
     */
    List<CircolareResponse> ottieniVisibili();
}
