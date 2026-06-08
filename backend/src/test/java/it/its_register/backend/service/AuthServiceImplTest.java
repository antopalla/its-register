package it.its_register.backend.service;

import it.its_register.backend.dto.request.LoginRequest;
import it.its_register.backend.dto.request.PrimoAccessoRequest;
import it.its_register.backend.dto.request.CambioPasswordRequest;
import it.its_register.backend.dto.request.PasswordDimenticataRequest;
import it.its_register.backend.dto.request.RefreshTokenRequest;
import it.its_register.backend.dto.response.LoginResponse;
import it.its_register.backend.exception.AuthenticationException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.model.RefreshToken;
import it.its_register.backend.model.Utente;
import it.its_register.backend.repository.PasswordResetRequestRepository;
import it.its_register.backend.repository.RefreshTokenRepository;
import it.its_register.backend.repository.UtenteRepository;
import it.its_register.backend.security.JwtService;
import it.its_register.backend.service.definition.CredenzialiService;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.PasswordGeneratorService;
import it.its_register.backend.service.impl.AuthServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.LocalDateTime;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthServiceImplTest {

    @Mock private AuthenticationManager    authenticationManager;
    @Mock private UtenteRepository         utenteRepository;
    @Mock private RefreshTokenRepository   refreshTokenRepository;
    @Mock private PasswordResetRequestRepository passwordResetRepository;
    @Mock private JwtService               jwtService;
    @Mock private PasswordEncoder          passwordEncoder;
    @Mock private CurrentUserService       currentUserService;
    @Mock private PasswordGeneratorService passwordGeneratorService;
    @Mock private CredenzialiService       credenzialiService;
    @Mock private ApplicationEventPublisher eventPublisher;

    @InjectMocks
    private AuthServiceImpl authService;

    private Utente utente;

    @BeforeEach
    void setUp() {
        utente = new Utente();
        utente.setId(1L);
        utente.setUsername("tutor_test");
        utente.setEmail("tutor@test.it");
        utente.setPasswordHash("$2a$10$hash");
        utente.setAttivo(true);
        utente.setPasswordDaModificare(false);
    }

    @Test
    @DisplayName("login | credenziali corrette restituisce token JWT")
    void testLogin_Success_OperazioneRiuscita() throws Exception {
        // setup
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(utente));
        when(jwtService.generaAccessToken(any(), eq(utente))).thenReturn("access.token");
        when(jwtService.generaRefreshToken(utente)).thenReturn("refresh.token");

        // call
        LoginResponse response = authService.login(new LoginRequest("tutor_test", "Password1!"));

        // assert
        assertEquals("access.token", response.accessToken());
        assertEquals("refresh.token", response.refreshToken());
        assertFalse(response.mustChangePassword());
        verify(refreshTokenRepository).save(any(RefreshToken.class));
    }

    @Test
    @DisplayName("login | credenziali errate lancia AuthenticationException")
    void testLogin_CredenzialErrate_LanciaEccezione() {
        // setup
        doThrow(new BadCredentialsException("bad")).when(authenticationManager).authenticate(any());

        // call + assert
        assertThrows(AuthenticationException.class,
                () -> authService.login(new LoginRequest("tutor_test", "wrong")));
    }

    @Test
    @DisplayName("login | utente con mustChangePassword=true | flag incluso nel token")
    void testLogin_MustChangePassword_ComportamentoAtteso() throws Exception {
        // setup
        utente.setPasswordDaModificare(true);
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(utente));
        when(jwtService.generaAccessToken(any(), eq(utente))).thenReturn("access.token");
        when(jwtService.generaRefreshToken(utente)).thenReturn("refresh.token");

        // call
        LoginResponse response = authService.login(new LoginRequest("tutor_test", "Password1!"));

        // assert
        assertTrue(response.mustChangePassword());
    }

    @Test
    @DisplayName("refresh | token valido emette nuovo access token")
    void testRefresh_Success_OperazioneRiuscita() throws Exception {
        // setup
        RefreshToken rt = RefreshToken.builder()
                .token("old.refresh")
                .utente(utente)
                .dataScadenza(LocalDateTime.now().plusDays(7))
                .build();
        when(refreshTokenRepository.findByToken("old.refresh")).thenReturn(Optional.of(rt));
        when(jwtService.generaAccessToken(any(), eq(utente))).thenReturn("new.access.token");

        // call
        LoginResponse response = authService.refresh(new RefreshTokenRequest("old.refresh"));

        // assert
        assertEquals("new.access.token", response.accessToken());
    }

    @Test
    @DisplayName("refresh | token scaduto lancia AuthenticationException")
    void testRefresh_TokenScaduto_ComportamentoAtteso() {
        // setup
        RefreshToken rt = RefreshToken.builder()
                .token("expired.token")
                .utente(utente)
                .dataScadenza(LocalDateTime.now().minusHours(1)) // scaduto
                .build();
        when(refreshTokenRepository.findByToken("expired.token")).thenReturn(Optional.of(rt));

        // call + assert
        assertThrows(AuthenticationException.class,
                () -> authService.refresh(new RefreshTokenRequest("expired.token")));
    }

    @Test
    @DisplayName("primoAccesso | password aggiornata, flag azzerato")
    void testPrimoAccesso_Success_OperazioneRiuscita() throws Exception {
        // setup
        when(currentUserService.getCurrentUser()).thenReturn(utente);
        when(passwordEncoder.encode("NewPass1!")).thenReturn("$2a$10$newHash");

        // call
        authService.primoAccesso(new PrimoAccessoRequest("NewPass1!", "NewPass1!"));

        // assert
        assertFalse(utente.isPasswordDaModificare());
        verify(utenteRepository).save(utente);
    }

    @Test
    @DisplayName("primoAccesso | password non coincidono lancia ValidationException")
    void testPrimoAccesso_PasswordNonCoincidono_ComportamentoAtteso() {
        // call + assert
        assertThrows(ValidationException.class,
                () -> authService.primoAccesso(new PrimoAccessoRequest("NewPass1!", "Different1!")));
    }

    @Test
    @DisplayName("cambiaPassword | password attuale errata lancia ValidationException")
    void testCambiaPassword_PasswordAttualeErrata_LanciaEccezione() {
        // setup
        when(currentUserService.getCurrentUser()).thenReturn(utente);
        when(passwordEncoder.matches("wrong", utente.getPasswordHash())).thenReturn(false);

        // call + assert
        assertThrows(ValidationException.class,
                () -> authService.cambiaPassword(new CambioPasswordRequest("wrong", "New1!", "New1!")));
    }

    @Test
    @DisplayName("richiediReset | username inesistente non lancia eccezione (anti-enumeration)")
    void testRichiediReset_UsernameNonEsiste_NonLanciaEccezione() {
        // setup
        when(utenteRepository.findByUsername("inesistente")).thenReturn(Optional.empty());

        // call + assert — nessuna eccezione, nessun evento
        assertDoesNotThrow(() -> authService.richiediReset(new PasswordDimenticataRequest("inesistente")));
        verify(eventPublisher, never()).publishEvent(any());
    }
}
