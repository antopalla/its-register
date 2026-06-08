package it.its_register.backend.exception;

import it.its_register.backend.exception.dto.ErrorResponse;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test per la gerarchia eccezioni e ErrorResponse — copre i metodi non ancora esercitati.
 */
class ExceptionHierarchyTest {

    @Test
    @DisplayName("BaseException.getStatus | restituisce lo status corretto")
    void testBaseException_GetStatus_ComportamentoAtteso() {
        ResourceNotFoundException ex = new ResourceNotFoundException("Test", 1L);
        assertEquals(HttpStatus.NOT_FOUND, ex.getStatus());
        assertTrue(ex.getMessage().contains("1"));
    }

    @Test
    @DisplayName("ResourceNotFoundException | costruttore con messaggio libero")
    void testResourceNotFoundException_MessaggioLibero_ComportamentoAtteso() {
        ResourceNotFoundException ex = new ResourceNotFoundException("Username non trovato");
        assertEquals(HttpStatus.NOT_FOUND, ex.getStatus());
        assertEquals("Username non trovato", ex.getMessage());
    }

    @Test
    @DisplayName("ValidationException | costruttore con campo + messaggio")
    void testValidationException_CampoMessaggio_ComportamentoAtteso() {
        ValidationException ex = new ValidationException("email", "formato non valido");
        assertEquals(HttpStatus.BAD_REQUEST, ex.getStatus());
        assertTrue(ex.getMessage().contains("email"));
        assertTrue(ex.getMessage().contains("formato non valido"));
    }

    @Test
    @DisplayName("ValidationException | costruttore solo messaggio")
    void testValidationException_SoloMessaggio_ComportamentoAtteso() {
        ValidationException ex = new ValidationException("Regola violata");
        assertEquals(HttpStatus.BAD_REQUEST, ex.getStatus());
        assertEquals("Regola violata", ex.getMessage());
    }

    @Test
    @DisplayName("ForbiddenException | status 403")
    void testForbiddenException_EccezioneCreata_Restituisce403() {
        ForbiddenException ex = new ForbiddenException("Non autorizzato");
        assertEquals(HttpStatus.FORBIDDEN, ex.getStatus());
    }

    @Test
    @DisplayName("AuthenticationException | status 401")
    void testAuthenticationException_EccezioneCreata_Restituisce401() {
        AuthenticationException ex = new AuthenticationException("Token non valido");
        assertEquals(HttpStatus.UNAUTHORIZED, ex.getStatus());
    }

    @Test
    @DisplayName("ConflictException | costruttore con causa")
    void testConflictException_ConCausa_ComportamentoAtteso() {
        IllegalStateException cause = new IllegalStateException("causa originale");
        ConflictException ex = new ConflictException("Conflitto", cause);
        assertEquals(HttpStatus.CONFLICT, ex.getStatus());
        assertEquals(cause, ex.getCause());
    }

    @Test
    @DisplayName("ErrorResponse | tutti i campi popolati correttamente")
    void testErrorResponse_AllFields_ComportamentoAtteso() {
        ErrorResponse resp = new ErrorResponse(HttpStatus.CONFLICT, "msg di test", "/api/test");
        assertEquals(409, resp.getStatus());
        assertEquals("Conflict", resp.getError());
        assertEquals("msg di test", resp.getMessage());
        assertEquals("/api/test", resp.getPath());
        assertNotNull(resp.getTimestamp());
    }

    @Test
    @DisplayName("ErrorResponse | setter funzionano correttamente")
    void testErrorResponse_Setters_ComportamentoAtteso() {
        ErrorResponse resp = new ErrorResponse(HttpStatus.OK, "ok", "/");
        resp.setMessage("nuovo messaggio");
        resp.setPath("/nuovo/path");
        assertEquals("nuovo messaggio", resp.getMessage());
        assertEquals("/nuovo/path", resp.getPath());
    }
}
