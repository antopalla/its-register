package it.its_register.backend.controller;

import it.its_register.backend.dto.request.LoginRequest;
import it.its_register.backend.dto.request.PasswordDimenticataRequest;
import it.its_register.backend.dto.request.PrimoAccessoRequest;
import it.its_register.backend.dto.request.RefreshTokenRequest;
import it.its_register.backend.dto.request.CambioPasswordRequest;
import it.its_register.backend.dto.response.LoginResponse;
import it.its_register.backend.service.definition.AuthService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per AuthController: verifica gli endpoint di autenticazione e gestione password.
 */
@ExtendWith(MockitoExtension.class)
class AuthControllerTest {

    @Mock  private AuthService    authService;
    @InjectMocks private AuthController authController;

    @Test
    @DisplayName("login | credenziali valide | restituisce 200 OK con token JWT")
    void testLogin_CredenzialiValide_Restituisce200OkConTokenJwt() throws Exception {
        LoginResponse loginResp = new LoginResponse("access", "refresh", false);
        when(authService.login(any())).thenReturn(loginResp);

        ResponseEntity<LoginResponse> result = authController.login(
                new LoginRequest("user", "pass"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals("access", result.getBody().accessToken());
        assertFalse(result.getBody().mustChangePassword());
    }

    @Test
    @DisplayName("login | utente con password da modificare | mustChangePassword true nel body")
    void testLogin_UtenteDaModificarePassword_MustChangePasswordTrueNelBody() throws Exception {
        when(authService.login(any())).thenReturn(new LoginResponse("tok", "ref", true));

        ResponseEntity<LoginResponse> result = authController.login(
                new LoginRequest("user", "pass"));

        assertTrue(result.getBody().mustChangePassword());
    }

    @Test
    @DisplayName("passwordDimenticata | username qualsiasi | restituisce sempre 200 OK")
    void testPasswordDimenticata_UsernameQualsiasi_RestitusiceSemlre200Ok() {
        doNothing().when(authService).richiediReset(any());
        ResponseEntity<Void> result = authController.passwordDimenticata(
                new PasswordDimenticataRequest("chiunque"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
    }

    @Test
    @DisplayName("refresh | refresh token valido | restituisce 200 OK con nuovo token")
    void testRefresh_RefreshTokenValido_Restituisce200OkConNuovoToken() {
        when(authService.refresh(any())).thenReturn(new LoginResponse("new-access", "refresh", false));

        ResponseEntity<LoginResponse> result = authController.refresh(new RefreshTokenRequest("refresh"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals("new-access", result.getBody().accessToken());
    }

    @Test
    @DisplayName("logout | refresh token valido | restituisce 200 OK")
    void testLogout_RefreshTokenValido_Restituisce200Ok() {
        doNothing().when(authService).logout(any());

        ResponseEntity<Void> result = authController.logout(new RefreshTokenRequest("refresh"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
    }

    @Test
    @DisplayName("primoAccesso | nuova password valida | restituisce 200 OK")
    void testPrimoAccesso_NuovaPasswordValida_Restituisce200Ok() {
        doNothing().when(authService).primoAccesso(any());

        ResponseEntity<Void> result = authController.primoAccesso(
                new PrimoAccessoRequest("NuovaPass1!", "NuovaPass1!"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
    }

    @Test
    @DisplayName("cambiaPassword | password corrente valida | restituisce 200 OK")
    void testCambiaPassword_PasswordCorrenteValida_Restituisce200Ok() {
        doNothing().when(authService).cambiaPassword(any());

        ResponseEntity<Void> result = authController.cambiaPassword(
                new CambioPasswordRequest("Vecchia1!", "Nuova1!", "Nuova1!"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
    }
}
