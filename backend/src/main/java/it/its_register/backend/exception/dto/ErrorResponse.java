package it.its_register.backend.exception.dto;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Getter;
import lombok.Setter;
import org.springframework.http.HttpStatus;

import java.time.LocalDateTime;

/**
 * Shape uniforme di ogni risposta di errore dell'API.
 * <p>
 * Tutti gli errori, indipendentemente dal tipo di eccezione, tornano
 * al client con questo formato JSON:
 * </p>
 * <pre>
 * {
 *   "timestamp": "2026-04-22 14:30:00",
 *   "status": 409,
 *   "error": "Conflict",
 *   "message": "Impossibile modificare una lezione già completata",
 *   "path": "/api/lezioni/42"
 * }
 * </pre>
 */
@Getter
@Setter
public class ErrorResponse {

    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime timestamp;

    private int status;

    /** Frase standard HTTP, es. "Not Found", "Conflict", "Bad Request". */
    private String error;

    /** Messaggio leggibile che descrive il problema specifico. */
    private String message;

    /** URI della request che ha causato l'errore. */
    private String path;

    /**
     * @param status  lo status HTTP da restituire
     * @param message la descrizione del problema
     * @param path    il path della request che ha fallito
     */
    public ErrorResponse(HttpStatus status, String message, String path) {
        this.timestamp = LocalDateTime.now();
        this.status    = status.value();
        this.error     = status.getReasonPhrase();
        this.message   = message;
        this.path      = path;
    }
}
