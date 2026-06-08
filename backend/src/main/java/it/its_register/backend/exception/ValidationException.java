package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Lanciata quando i dati in ingresso violano una regola di business,
 * indipendentemente dalla bean validation (@Valid sul DTO).
 * Produce HTTP 400 Bad Request.
 *
 * <p>Esempi di utilizzo:
 * <ul>
 *   <li>Lo studente non è iscritto all'edizione corrente</li>
 *   <li>La password attuale fornita non corrisponde a quella sul DB</li>
 *   <li>Le date di inizio/fine stage sono invertite</li>
 * </ul>
 * </p>
 */
public class ValidationException extends BaseException {

    /**
     * Messaggio generico, senza riferimento a un campo specifico.
     *
     * @param messaggio descrizione della violazione
     */
    public ValidationException(String messaggio) {
        super(messaggio, HttpStatus.BAD_REQUEST);
    }

    /**
     * Messaggio con campo specifico, utile quando si vuole indicare
     * esattamente quale dato è sbagliato (es. "passwordAttuale: non corretta").
     *
     * @param campo     il nome del campo che ha causato l'errore
     * @param messaggio la descrizione del problema
     */
    public ValidationException(String campo, String messaggio) {
        super(campo + ": " + messaggio, HttpStatus.BAD_REQUEST);
    }
}
