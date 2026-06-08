package it.its_register.backend.service;

import it.its_register.backend.dto.request.*;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.security.JwtService;
import it.its_register.backend.service.definition.*;
import it.its_register.backend.service.impl.AuthServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.LocalDateTime;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Copertura complementare per AuthService: logout, resetPassword, richiediReset e cambiaPassword.
 */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class AuthServiceComplementareTest {

    @Mock private AuthenticationManager          authenticationManager;
    @Mock private UtenteRepository               utenteRepository;
    @Mock private RefreshTokenRepository         refreshTokenRepository;
    @Mock private PasswordResetRequestRepository passwordResetRepository;
    @Mock private JwtService                     jwtService;
    @Mock private PasswordEncoder                passwordEncoder;
    @Mock private CurrentUserService             currentUserService;
    @Mock private PasswordGeneratorService       passwordGeneratorService;
    @Mock private CredenzialiService             credenzialiService;
    @Mock private ApplicationEventPublisher      eventPublisher;

    @InjectMocks
    private AuthServiceImpl authService;

    private Utente utente;

    @BeforeEach
    void setUp() {
        utente = new Tutor();
        utente.setId(5L);
        utente.setUsername("tutor_test");
        utente.setEmail("tutor@test.it");
        utente.setPasswordHash("$2a$10$hash");
        utente.setAttivo(true);
        utente.setPasswordDaModificare(false);
    }

    @Test
    @DisplayName("logout | refresh token valido | token revocato e rimosso")
    void testLogout_RefreshTokenValido_TokenRevocatoERimosso() {
        RefreshToken rt = RefreshToken.builder()
                .token("old.refresh").utente(utente)
                .dataScadenza(LocalDateTime.now().plusDays(7)).build();
        when(refreshTokenRepository.findByToken("old.refresh")).thenReturn(Optional.of(rt));

        authService.logout(new RefreshTokenRequest("old.refresh"));

        verify(refreshTokenRepository).delete(rt);
    }

    @Test
    @DisplayName("logout | token inesistente | nessuna eccezione sollevata")
    void testLogout_TokenInesistente_NessunEccezioneSollevata() {
        when(refreshTokenRepository.findByToken("inesistente")).thenReturn(Optional.empty());

        assertDoesNotThrow(() -> authService.logout(new RefreshTokenRequest("inesistente")));
        verify(refreshTokenRepository, never()).delete(any());
    }

    @Test
    @DisplayName("richiediReset | utente trovato | richiesta creata ed evento pubblicato")
    void testRichiediReset_UtenteTrovato_RichiestaCreataEdEventoPubblicato() {
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(utente));
        when(passwordResetRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        authService.richiediReset(new PasswordDimenticataRequest("tutor_test"));

        verify(passwordResetRepository).save(argThat(r ->
                r.getStato() == StatoReset.APERTA));
        verify(eventPublisher).publishEvent(any());
    }

    @Test
    @DisplayName("resetPassword | utente esistente | nuova password generata e flag impostato")
    void testResetPassword_UtenteEsistente_NuovaPasswordGenerataEFlagImpostato() throws Exception {
        when(utenteRepository.findById(5L)).thenReturn(Optional.of(utente));
        when(passwordGeneratorService.genera()).thenReturn("NewPass1!");
        when(passwordEncoder.encode("NewPass1!")).thenReturn("$newHash");
        when(utenteRepository.save(utente)).thenReturn(utente);
        when(credenzialiService.generaFileSingolo(utente, "NewPass1!"))
                .thenReturn(CredenzialDownloadResponse.builder().downloadUrl("/url").build());

        authService.resetPassword(5L);

        assertTrue(utente.isPasswordDaModificare());
        verify(refreshTokenRepository).deleteByUtenteId(5L);
    }

    @Test
    @DisplayName("cambiaPassword | password corrente valida | password aggiornata correttamente")
    void testCambiaPassword_PasswordCorrenteValida_PasswordAggiornataCorrettamente() throws Exception {
        when(currentUserService.getCurrentUser()).thenReturn(utente);
        when(passwordEncoder.matches("OldPass1!", utente.getPasswordHash())).thenReturn(true);
        when(passwordEncoder.encode("NewPass1!")).thenReturn("$newHash");
        when(utenteRepository.save(utente)).thenReturn(utente);

        authService.cambiaPassword(new CambioPasswordRequest("OldPass1!", "NewPass1!", "NewPass1!"));

        verify(utenteRepository).save(utente);
    }

    @Test
    @DisplayName("cambiaPassword | conferma diversa dalla nuova password | ValidationException sollevata")
    void testCambiaPassword_ConfermaDiversaDaNuovaPassword_ValidationExceptionSollevata() {
        assertThrows(ValidationException.class,
                () -> authService.cambiaPassword(
                        new CambioPasswordRequest("OldPass1!", "NewPass1!", "Diversa1!")));
    }
}
