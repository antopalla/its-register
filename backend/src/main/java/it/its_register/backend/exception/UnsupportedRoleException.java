package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Eccezione lanciata quando un ruolo non supportato tenta un'operazione riservata.
 * Produce HTTP 400 Bad Request.
 * <p>
 * Usata tipicamente nei metodi factory/costruttori che discriminano il ruolo utente
 * (es. {@code costruisciUtente}) quando il discriminatore ricevuto non corrisponde
 * ad alcun tipo conosciuto.
 * </p>
 */
public class UnsupportedRoleException extends BaseException {

    /**
     * @param ruolo il valore del ruolo non supportato
     */
    public UnsupportedRoleException(String ruolo) {
        super("Ruolo non supportato per questa operazione: " + ruolo, HttpStatus.BAD_REQUEST);
    }
}
