package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Lanciata in due scenari principali:
 * <ol>
 *   <li>Transizioni di stato non consentite sul ciclo di vita della lezione
 *       (wrappa le {@link IllegalStateException} del pattern State)</li>
 *   <li>Duplicati logici che violano un invariante di business
 *       (es. studente già iscritto, export job già in elaborazione)</li>
 * </ol>
 * Produce HTTP 409 Conflict.
 */
public class ConflictException extends BaseException {

    /**
     * @param messaggio descrizione del conflitto
     */
    public ConflictException(String messaggio) {
        super(messaggio, HttpStatus.CONFLICT);
    }

    /**
     * Costruttore con causa originale — usato quando si wrappa
     * una {@link IllegalStateException} del pattern State, per non perdere
     * lo stack trace originale.
     *
     * @param messaggio descrizione del conflitto
     * @param cause     l'eccezione originale che ha scatenato il conflitto
     */
    public ConflictException(String messaggio, Throwable cause) {
        super(messaggio, cause, HttpStatus.CONFLICT);
    }
}
