package it.its_register.backend.exception;

import io.jsonwebtoken.ExpiredJwtException;
import it.its_register.backend.exception.dto.ErrorResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.ConstraintViolationException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.orm.ObjectOptimisticLockingFailureException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.validation.BindException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.multipart.MaxUploadSizeExceededException;

import java.util.stream.Collectors;

/**
 * Punto unico di gestione degli errori per tutta l'API REST.
 * <p>
 * Intercetta tutte le eccezioni che risalgono dai controller e dai service,
 * le trasforma in un {@link ErrorResponse} con formato uniforme e restituisce
 * lo status HTTP corretto. In questo modo i controller non devono mai
 * gestire gli errori manualmente.
 * </p>
 */
@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    // ===== ECCEZIONI BaseException =====

    /**
     * Gestisce tutte le eccezioni custom che estendono {@link BaseException}.
     * Lo status HTTP è già embedded nell'eccezione stessa, quindi non serve
     * un handler separato per ogni sottoclasse.
     */
    @ExceptionHandler(BaseException.class)
    public ResponseEntity<ErrorResponse> handleBaseException(
            BaseException ex, HttpServletRequest request) {
        log.warn("Eccezione applicativa [{}]: {}", ex.getStatus(), ex.getMessage());
        ErrorResponse body = new ErrorResponse(ex.getStatus(), ex.getMessage(), request.getRequestURI());
        return new ResponseEntity<>(body, ex.getStatus());
    }

    // ===== PATTERN STATE: transizioni non consentite =====

    /**
     * Le classi del pattern State lanciano {@link IllegalStateException} quando
     * una transizione non è permessa (es. firmare una lezione già completata).
     * Torna 409 Conflict — il client deve sapere che c'è un conflitto di stato,
     * non un errore generico del server.
     */
    @ExceptionHandler(IllegalStateException.class)
    public ResponseEntity<ErrorResponse> handleIllegalState(
            IllegalStateException ex, HttpServletRequest request) {
        log.warn("Transizione di stato non consentita: {}", ex.getMessage());
        ErrorResponse body = new ErrorResponse(HttpStatus.CONFLICT, ex.getMessage(), request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.CONFLICT);
    }

    // ===== VALIDAZIONE INPUT =====

    /**
     * Scatta quando @Valid fallisce su un @RequestBody. Aggrega tutti gli errori
     * di campo in un unico messaggio leggibile separato da virgole.
     */
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErrorResponse> handleMethodArgumentNotValid(
            MethodArgumentNotValidException ex, HttpServletRequest request) {
        String messaggio = ex.getBindingResult()
                .getFieldErrors()
                .stream()
                .map(e -> e.getField() + ": " + e.getDefaultMessage())
                .collect(Collectors.joining(", "));
        log.warn("Validazione fallita: {}", messaggio);
        ErrorResponse body = new ErrorResponse(HttpStatus.BAD_REQUEST, messaggio, request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.BAD_REQUEST);
    }

    /**
     * Scatta per @Validated su parametri di path o query (es. @NotNull su @PathVariable).
     */
    @ExceptionHandler(ConstraintViolationException.class)
    public ResponseEntity<ErrorResponse> handleConstraintViolation(
            ConstraintViolationException ex, HttpServletRequest request) {
        String messaggio = ex.getConstraintViolations()
                .stream()
                .map(v -> v.getPropertyPath() + ": " + v.getMessage())
                .collect(Collectors.joining(", "));
        log.warn("Constraint violation: {}", messaggio);
        ErrorResponse body = new ErrorResponse(HttpStatus.BAD_REQUEST, messaggio, request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.BAD_REQUEST);
    }

    /**
     * Gestisce i bind error su form data o parametri query semplici.
     */
    @ExceptionHandler(BindException.class)
    public ResponseEntity<ErrorResponse> handleBindException(
            BindException ex, HttpServletRequest request) {
        String messaggio = ex.getBindingResult()
                .getFieldErrors()
                .stream()
                .map(e -> e.getField() + ": " + e.getDefaultMessage())
                .collect(Collectors.joining(", "));
        log.warn("Bind error: {}", messaggio);
        ErrorResponse body = new ErrorResponse(HttpStatus.BAD_REQUEST, messaggio, request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.BAD_REQUEST);
    }

    /**
     * Argomento non valido passato a un metodo di business (es. path documento non sicuro).
     * Un 400 è più appropriato di un 500 — il chiamante ha passato dati non accettabili.
     */
    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseEntity<ErrorResponse> handleIllegalArgument(
            IllegalArgumentException ex, HttpServletRequest request) {
        log.warn("Argomento non valido: {}", ex.getMessage());
        ErrorResponse body = new ErrorResponse(HttpStatus.BAD_REQUEST, ex.getMessage(), request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.BAD_REQUEST);
    }

    // ===== SICUREZZA =====

    /**
     * Credenziali errate al login.
     */
    @ExceptionHandler(BadCredentialsException.class)
    public ResponseEntity<ErrorResponse> handleBadCredentials(
            BadCredentialsException ex, HttpServletRequest request) {
        // Messaggio generico per non rivelare se è sbagliato username o password
        log.warn("Tentativo di login con credenziali errate su {}", request.getRequestURI());
        ErrorResponse body = new ErrorResponse(HttpStatus.UNAUTHORIZED, "Credenziali non valide", request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.UNAUTHORIZED);
    }

    /**
     * Accesso negato da @PreAuthorize o da un filtro di sicurezza.
     */
    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<ErrorResponse> handleAccessDenied(
            AccessDeniedException ex, HttpServletRequest request) {
        log.warn("Accesso negato a {} per utente corrente", request.getRequestURI());
        ErrorResponse body = new ErrorResponse(HttpStatus.FORBIDDEN, "Accesso negato", request.getRequestURI());
        return new ResponseEntity<>(body, HttpStatus.FORBIDDEN);
    }

    // ===== CONCORRENZA =====

    /**
     * Scatta quando due thread cercano di aggiornare lo stesso ExportJob contemporaneamente
     * (@Version su ExportJob). Il client può riprovare più tardi.
     */
    @ExceptionHandler(ObjectOptimisticLockingFailureException.class)
    public ResponseEntity<ErrorResponse> handleOptimisticLocking(
            ObjectOptimisticLockingFailureException ex, HttpServletRequest request) {
        log.warn("Conflitto di ottimistic lock su {}: {}", request.getRequestURI(), ex.getMessage());
        ErrorResponse body = new ErrorResponse(
                HttpStatus.CONFLICT,
                "Risorsa modificata da un altro processo, riprova tra qualche istante",
                request.getRequestURI()
        );
        return new ResponseEntity<>(body, HttpStatus.CONFLICT);
    }

    // ===== JWT SCADUTO =====

    /**
     * Token JWT scaduto — aggiunge header X-Flag-Unauthorized: true per segnalare
     * al frontend Flutter di fare logout immediato e cancellare i token salvati.
     * Nella maggior parte dei casi questo è gestito direttamente dal JwtAuthenticationFilter,
     * ma questo handler copre i casi in cui l'eccezione arriva attraverso la filter chain.
     */
    @ExceptionHandler(ExpiredJwtException.class)
    public ResponseEntity<ErrorResponse> handleExpiredJwt(
            ExpiredJwtException ex, HttpServletRequest request) {
        log.warn("Token JWT scaduto su {}", request.getRequestURI());
        HttpHeaders headers = new HttpHeaders();
        headers.set("X-Flag-Unauthorized", "true");
        ErrorResponse body = new ErrorResponse(HttpStatus.UNAUTHORIZED, "Token scaduto", request.getRequestURI());
        return new ResponseEntity<>(body, headers, HttpStatus.UNAUTHORIZED);
    }

    // ===== CATCH-ALL =====

    /**
     * File troppo grande per i limiti configurati in spring.servlet.multipart.
     */
    @ExceptionHandler(MaxUploadSizeExceededException.class)
    public ResponseEntity<ErrorResponse> handleMaxUploadSize(
            MaxUploadSizeExceededException ex, HttpServletRequest request) {
        log.warn("File troppo grande su {}: {}", request.getRequestURI(), ex.getMessage());
        ErrorResponse body = new ErrorResponse(
                HttpStatus.PAYLOAD_TOO_LARGE,
                "File troppo grande. Dimensione massima consentita: 50 MB",
                request.getRequestURI()
        );
        return new ResponseEntity<>(body, HttpStatus.PAYLOAD_TOO_LARGE);
    }

    /**
     * Rete di sicurezza per tutto quello che non è stato gestito sopra.
     * Logga lo stack trace completo — in produzione questi vanno monitorati
     * perché indicano casi non previsti.
     */
    @ExceptionHandler(Exception.class)
    public ResponseEntity<ErrorResponse> handleGenericException(
            Exception ex, HttpServletRequest request) {
        log.error("Errore non gestito su {}: {}", request.getRequestURI(), ex.getMessage(), ex);
        ErrorResponse body = new ErrorResponse(
                HttpStatus.INTERNAL_SERVER_ERROR,
                "Errore interno del server",
                request.getRequestURI()
        );
        return new ResponseEntity<>(body, HttpStatus.INTERNAL_SERVER_ERROR);
    }

}
