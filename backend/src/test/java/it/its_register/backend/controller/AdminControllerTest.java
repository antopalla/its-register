package it.its_register.backend.controller;

import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.service.definition.AuthService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * Unit test per AdminController: verifica il reset password e la generazione del link credenziali.
 */
@ExtendWith(MockitoExtension.class)
class AdminControllerTest {

    @Mock private AuthService authService;
    @InjectMocks private AdminController adminController;

    @Test
    @DisplayName("resetPassword | utente esistente | restituisce 200 OK con URL credenziali")
    void testResetPassword_UtenteEsistente_Restituisce200OkConUrlCredenziali() {
        when(authService.resetPassword(1L))
                .thenReturn(CredenzialDownloadResponse.builder()
                        .downloadUrl("/api/users/1/credenziali")
                        .scadenzaOre(24)
                        .build());

        var response = adminController.resetPassword(1L);

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertEquals("/api/users/1/credenziali", response.getBody().getDownloadUrl());
        verify(authService).resetPassword(1L);
    }
}
