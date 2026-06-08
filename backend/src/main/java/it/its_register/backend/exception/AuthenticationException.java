package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Lanciata quando le credenziali fornite non sono valide o quando
 * manca lo stato di autenticazione necessario per procedere.
 * Produce HTTP 401 Unauthorized.
 *
 * <p>Nota: Spring Security gestisce autonomamente la maggior parte dei
 * casi di autenticazione mancante (token assente o scaduto) tramite
 * {@code JwtAuthenticationFilter}. Questa eccezione è per i casi
 * in cui la logica di business deve rifiutare esplicitamente
 * una richiesta per motivi legati all'identità dell'utente.</p>
 */
public class AuthenticationException extends BaseException {

    /**
     * @param messaggio descrizione del problema di autenticazione
     */
    public AuthenticationException(String messaggio) {
        super(messaggio, HttpStatus.UNAUTHORIZED);
    }
}
