package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Lanciata quando l'utente è autenticato ma non ha i permessi
 * per accedere a una risorsa specifica o compiere un'azione.
 * Produce HTTP 403 Forbidden.
 *
 * <p>Diversa da {@link AuthenticationException}: qui l'utente è noto
 * al sistema, semplicemente non può fare quello che sta cercando di fare.
 * Esempi: un tutor che prova a validare il diario di uno studente
 * assegnato a un altro tutor, o un docente che inserisce voti su un
 * modulo che non insegna.</p>
 */
public class ForbiddenException extends BaseException {

    /**
     * @param messaggio descrizione del motivo per cui l'accesso è negato
     */
    public ForbiddenException(String messaggio) {
        super(messaggio, HttpStatus.FORBIDDEN);
    }
}
