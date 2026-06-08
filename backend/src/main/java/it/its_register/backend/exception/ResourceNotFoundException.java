package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Lanciata quando una risorsa richiesta non esiste nel database.
 * Produce HTTP 404 Not Found.
 */
public class ResourceNotFoundException extends BaseException {

    /**
     * Costruttore di convenienza che genera un messaggio standard
     * del tipo "Lezione non trovata con id: 42".
     *
     * @param tipoRisorsa il nome della classe o della risorsa cercata
     * @param id          l'identificativo che non ha trovato corrispondenza
     */
    public ResourceNotFoundException(String tipoRisorsa, Object id) {
        super(tipoRisorsa + " non trovato con id: " + id, HttpStatus.NOT_FOUND);
    }

    /**
     * Costruttore con messaggio libero, per i casi in cui l'id non è sufficiente
     * a descrivere la ricerca (es. ricerca per username o codice fiscale).
     *
     * @param messaggio descrizione del dato non trovato
     */
    public ResourceNotFoundException(String messaggio) {
        super(messaggio, HttpStatus.NOT_FOUND);
    }
}
