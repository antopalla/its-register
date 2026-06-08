package it.its_register.backend.exception;

import org.springframework.http.HttpStatus;

/**
 * Classe base astratta per tutte le eccezioni applicative di ITS Register.
 * <p>
 * Ogni eccezione di business estende questa classe e porta con sé
 * lo status HTTP da restituire al client, così il {@code GlobalExceptionHandler}
 * non deve sapere nulla del tipo specifico per costruire la risposta giusta.
 * </p>
 */
public abstract class BaseException extends RuntimeException {

    private final HttpStatus status;

    protected BaseException(String messaggio, HttpStatus status) {
        super(messaggio);
        this.status = status;
    }

    protected BaseException(String messaggio, Throwable cause, HttpStatus status) {
        super(messaggio, cause);
        this.status = status;
    }

    public HttpStatus getStatus() {
        return status;
    }
}
