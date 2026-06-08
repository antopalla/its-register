package it.its_register.backend.security;

import it.its_register.backend.exception.AuthenticationException;
import it.its_register.backend.model.Tutor;
import it.its_register.backend.model.Utente;
import it.its_register.backend.repository.UtenteRepository;
import it.its_register.backend.service.impl.CurrentUserServiceImpl;
import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per CurrentUserServiceImpl: verifica il recupero dell'utente autenticato
 * dal SecurityContext e dal database.
 */
@ExtendWith(MockitoExtension.class)
class CurrentUserServiceImplTest {

    @Mock private UtenteRepository utenteRepository;
    @Mock private EntityManager    entityManager;

    @InjectMocks
    private CurrentUserServiceImpl currentUserService;

    private JwtUserPrincipal principal;

    @BeforeEach
    void setUp() {
        principal = new JwtUserPrincipal(
                42L, "tutor_test", "TUTOR", "tutor@test.it",
                List.of(new SimpleGrantedAuthority("ROLE_TUTOR")));

        SecurityContextHolder.getContext().setAuthentication(
                new UsernamePasswordAuthenticationToken(principal, null, principal.getAuthorities()));
    }

    @Test
    @DisplayName("getCurrentUserId | utente autenticato | restituisce l'ID dal principal")
    void testGetCurrentUserId_UtenteAutenticato_RestitoisceIdDalPrincipal() {
        assertEquals(42L, currentUserService.getCurrentUserId());
    }

    @Test
    @DisplayName("getCurrentUserRole | utente autenticato | restituisce il ruolo dal principal")
    void testGetCurrentUserRole_UtenteAutenticato_RestitoisceRuoloDalPrincipal() {
        assertEquals("TUTOR", currentUserService.getCurrentUserRole());
    }

    @Test
    @DisplayName("getCurrentUser | utente esistente nel DB | restituisce l'utente caricato")
    void testGetCurrentUser_UtenteEsistenteNelDb_RestitoisceUtenteCaricato() {
        Tutor tutor = new Tutor(); tutor.setId(42L);
        when(utenteRepository.findById(42L)).thenReturn(Optional.of(tutor));
        Utente result = currentUserService.getCurrentUser();
        assertEquals(42L, result.getId());
    }

    @Test
    @DisplayName("getCurrentUser | utente non trovato nel DB | lancia AuthenticationException")
    void testGetCurrentUser_UtenteNonTrovatoNelDb_LanciaAuthenticationException() {
        when(utenteRepository.findById(42L)).thenReturn(Optional.empty());
        assertThrows(AuthenticationException.class, () -> currentUserService.getCurrentUser());
    }

    @Test
    @DisplayName("getCurrentUserReference | proxy JPA richiesto | restituisce proxy senza DB hit")
    void testGetCurrentUserReference_ProxyJpaRichiesto_RestitoisceProxySenzaDbHit() {
        Tutor proxy = new Tutor(); proxy.setId(42L);
        when(entityManager.getReference(Utente.class, 42L)).thenReturn(proxy);
        Utente ref = currentUserService.getCurrentUserReference();
        assertEquals(42L, ref.getId());
        verify(utenteRepository, never()).findById(any());
    }

    @Test
    @DisplayName("getCurrentUserId | nessuna autenticazione nel contesto | lancia AuthenticationException")
    void testGetCurrentUserId_NessunAutenticazioneNelContesto_LanciaAuthenticationException() {
        SecurityContextHolder.clearContext();
        assertThrows(AuthenticationException.class, () -> currentUserService.getCurrentUserId());
    }
}
