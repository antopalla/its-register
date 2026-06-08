package it.its_register.backend.exception;

import it.its_register.backend.exception.dto.ErrorResponse;
import jakarta.servlet.http.HttpServletRequest;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.Set;

import org.springframework.orm.ObjectOptimisticLockingFailureException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.BadCredentialsException;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class GlobalExceptionHandlerTest {

    @InjectMocks
    private GlobalExceptionHandler handler;

    @Mock
    private HttpServletRequest request;

    @BeforeEach
    void setUp() {
        when(request.getRequestURI()).thenReturn("/api/test");
    }

    @Test
    @DisplayName("handleBaseException - ResourceNotFoundException | 404")
    void testResourceNotFoundException_EccezioneRilevata_Restituisce404() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleBaseException(
                new ResourceNotFoundException("Lezione", 42L), request);

        // assert
        assertEquals(HttpStatus.NOT_FOUND, resp.getStatusCode());
        assertEquals(404, resp.getBody().getStatus());
        assertTrue(resp.getBody().getMessage().contains("42"));
    }

    @Test
    @DisplayName("handleBaseException - ValidationException | 400")
    void testValidationException_EccezioneRilevata_Restituisce400() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleBaseException(
                new ValidationException("campo", "valore non valido"), request);

        // assert
        assertEquals(HttpStatus.BAD_REQUEST, resp.getStatusCode());
    }

    @Test
    @DisplayName("handleBaseException - ForbiddenException | 403")
    void testForbiddenException_EccezioneRilevata_Restituisce403() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleBaseException(
                new ForbiddenException("Non autorizzato"), request);

        // assert
        assertEquals(HttpStatus.FORBIDDEN, resp.getStatusCode());
    }

    @Test
    @DisplayName("handleBaseException - AuthenticationException | 401")
    void testAuthenticationException_EccezioneRilevata_Restituisce401() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleBaseException(
                new AuthenticationException("Credenziali non valide"), request);

        // assert
        assertEquals(HttpStatus.UNAUTHORIZED, resp.getStatusCode());
    }

    @Test
    @DisplayName("handleBaseException - ConflictException | 409")
    void testConflictException_EccezioneRilevata_Restituisce409() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleBaseException(
                new ConflictException("Duplicato"), request);

        // assert
        assertEquals(HttpStatus.CONFLICT, resp.getStatusCode());
    }

    @Test
    @DisplayName("handleIllegalState - State pattern violation | 409")
    void testIllegalStateException_EccezioneRilevata_Restituisce422() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleIllegalState(
                new IllegalStateException("Lezione già completata"), request);

        // assert
        assertEquals(HttpStatus.CONFLICT, resp.getStatusCode());
        assertEquals("Lezione già completata", resp.getBody().getMessage());
    }

    @Test
    @DisplayName("handleIllegalArgument - Builder validation | 400")
    void testIllegalArgumentException_EccezioneRilevata_Restituisce400() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleIllegalArgument(
                new IllegalArgumentException("destinatario null"), request);

        // assert
        assertEquals(HttpStatus.BAD_REQUEST, resp.getStatusCode());
    }

    @Test
    @DisplayName("handleBadCredentials - login fallito | 401 con messaggio generico")
    void testBadCredentials_EccezioneRilevata_Restituisce401() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleBadCredentials(
                new BadCredentialsException("wrong"), request);

        // assert
        assertEquals(HttpStatus.UNAUTHORIZED, resp.getStatusCode());
        // Messaggio generico per non rivelare se username o password è sbagliato
        assertEquals("Credenziali non valide", resp.getBody().getMessage());
    }

    @Test
    @DisplayName("handleAccessDenied - @PreAuthorize fallito | 403")
    void testAccessDenied_EccezioneRilevata_Restituisce403() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleAccessDenied(
                new AccessDeniedException("denied"), request);

        // assert
        assertEquals(HttpStatus.FORBIDDEN, resp.getStatusCode());
        assertEquals("Accesso negato", resp.getBody().getMessage());
    }

    @Test
    @DisplayName("handleOptimisticLocking - ExportJob conflitto | 409")
    void testOptimisticLocking_EccezioneRilevata_Restituisce409() {
        // call
        ResponseEntity<ErrorResponse> resp = handler.handleOptimisticLocking(
                new ObjectOptimisticLockingFailureException("ExportJob", "id"), request);

        // assert
        assertEquals(HttpStatus.CONFLICT, resp.getStatusCode());
        assertTrue(resp.getBody().getMessage().contains("riprova"));
    }

     @Test
     @DisplayName("handleGenericException - errore non gestito | 500")
     void testGenericException_EccezioneRilevata_Restituisce500() {
         // call
         ResponseEntity<ErrorResponse> resp = handler.handleGenericException(
                 new RuntimeException("errore inaspettato"), request);

         // assert
         assertEquals(HttpStatus.INTERNAL_SERVER_ERROR, resp.getStatusCode());
         assertEquals("Errore interno del server", resp.getBody().getMessage());
     }

     @Test
     @DisplayName("handleExpiredJwt - token JWT scaduto | 401")
     void testExpiredJwt_EccezioneRilevata_Restituisce401() {
         // setup
         io.jsonwebtoken.ExpiredJwtException ex = new io.jsonwebtoken.ExpiredJwtException(
                 null, null, "Token scaduto");

         // call
         ResponseEntity<ErrorResponse> resp = handler.handleExpiredJwt(ex, request);

         // assert
         assertEquals(HttpStatus.UNAUTHORIZED, resp.getStatusCode());
     }

     @Test
     @DisplayName("handleMaxUploadSize - file troppo grande | 413")
     void testMaxUploadSize_EccezioneRilevata_Restituisce413() {
         // setup
         org.springframework.web.multipart.MaxUploadSizeExceededException ex =
                 new org.springframework.web.multipart.MaxUploadSizeExceededException(5_000_000L);

         // call
         ResponseEntity<ErrorResponse> resp = handler.handleMaxUploadSize(ex, request);

         // assert
         assertEquals(HttpStatus.PAYLOAD_TOO_LARGE, resp.getStatusCode());
     }

     @Test
     @DisplayName("handleConstraintViolation - violazione vincolo | 400")
     void testConstraintViolation_EccezioneRilevata_Restituisce409() {
         // setup — crea ConstraintViolationException con un violation mock
         jakarta.validation.ConstraintViolation<?> violation = mock(jakarta.validation.ConstraintViolation.class);
         when(violation.getPropertyPath()).thenReturn(
                 mock(jakarta.validation.Path.class, inv -> "campo.nome"));
         when(violation.getMessage()).thenReturn("non può essere vuoto");
         jakarta.validation.ConstraintViolationException ex =
                 new jakarta.validation.ConstraintViolationException(Set.of(violation));

         // call
         ResponseEntity<ErrorResponse> resp = handler.handleConstraintViolation(ex, request);

         // assert
         assertEquals(HttpStatus.BAD_REQUEST, resp.getStatusCode());
     }

     @Test
     @DisplayName("handleBindException - bind error su form data | 400")
     void testBindException_EccezioneRilevata_Restituisce400() {
         // setup — addError evita la lettura della property sull'oggetto target
         org.springframework.validation.BindException ex =
                 new org.springframework.validation.BindException(new Object(), "oggetto");
         ex.addError(new org.springframework.validation.FieldError(
                 "oggetto", "campo", "non può essere vuoto"));

         // call
         ResponseEntity<ErrorResponse> resp = handler.handleBindException(ex, request);

         // assert
         assertEquals(HttpStatus.BAD_REQUEST, resp.getStatusCode());
         assertTrue(resp.getBody().getMessage().contains("campo"));
     }

     @Test
     @DisplayName("ErrorResponse | campi popolati correttamente")
     void testErrorResponseFields_CampiImpostati_CampiRestituiti() {
         // call
         ErrorResponse resp = new ErrorResponse(HttpStatus.NOT_FOUND, "msg", "/path");

         // assert
         assertEquals(404, resp.getStatus());
         assertEquals("Not Found", resp.getError());
         assertEquals("msg", resp.getMessage());
         assertEquals("/path", resp.getPath());
         assertNotNull(resp.getTimestamp());
     }
 }
