package it.its_register.backend.security;

import jakarta.servlet.FilterChain;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.User;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per JwtAuthenticationFilter: verifica il comportamento del filtro
 * con token assente, non valido, valido e scaduto.
 */
@ExtendWith(MockitoExtension.class)
class JwtAuthenticationFilterTest {

    @Mock private JwtService     jwtService;
    @InjectMocks private JwtAuthenticationFilter filter;

    @Mock private HttpServletRequest  request;
    @Mock private HttpServletResponse response;
    @Mock private FilterChain         chain;

    private static final String SECRET =
            "dGVzdFNlY3JldEtleUZvckpXVFRlc3RpbmdPbmx5Tm90Rm9yUHJvZHVjdGlvbg==";

    @BeforeEach
    void setUp() {
        SecurityContextHolder.clearContext();
    }

    @Test
    @DisplayName("doFilterInternal | header Authorization assente | passa la chain senza autenticare")
    void testDoFilterInternal_HeaderAuthorizationAssente_PassaLaChainSenzaAutenticare() throws Exception {
        when(request.getHeader("Authorization")).thenReturn(null);

        filter.doFilterInternal(request, response, chain);

        verify(chain).doFilter(request, response);
        verify(jwtService, never()).estraiUsername(any());
    }

    @Test
    @DisplayName("doFilterInternal | header non Bearer | passa la chain senza autenticare")
    void testDoFilterInternal_HeaderNonBearer_PassaLaChainSenzaAutenticare() throws Exception {
        when(request.getHeader("Authorization")).thenReturn("Basic dXNlcjpwYXNz");

        filter.doFilterInternal(request, response, chain);

        verify(chain).doFilter(request, response);
    }

    @Test
    @DisplayName("doFilterInternal | token valido | imposta il SecurityContext e passa la chain")
    void testDoFilterInternal_TokenValido_ImpostaSecurityContextEPassaLaChain() throws Exception {
        JwtService realService = new JwtService(SECRET, 900000L, 604800000L);
        User user = (User) User.withUsername("tutor").password("x").roles("TUTOR").build();
        String token = realService.generaAccessToken(
                Map.of("ruolo", "TUTOR", "uid", 1L, "mail", "t@t.it", "mustChangePassword", false),
                user);

        when(request.getHeader("Authorization")).thenReturn("Bearer " + token);
        when(jwtService.estraiUsername(token)).thenReturn("tutor");
        when(jwtService.isTokenValido(token, "tutor")).thenReturn(true);
        when(jwtService.estraiRuolo(token)).thenReturn("TUTOR");
        when(jwtService.estraiUserId(token)).thenReturn(1L);
        when(jwtService.estraiEmail(token)).thenReturn("t@t.it");

        filter.doFilterInternal(request, response, chain);

        assertNotNull(SecurityContextHolder.getContext().getAuthentication());
        verify(chain).doFilter(request, response);
    }

    @Test
    @DisplayName("doFilterInternal | token scaduto | risponde 401 con header X-Flag-Unauthorized")
    void testDoFilterInternal_TokenScaduto_Risponde401ConHeaderXFlagUnauthorized() throws Exception {
        StringWriter sw = new StringWriter();
        when(request.getHeader("Authorization")).thenReturn("Bearer expired.token");
        when(jwtService.estraiUsername("expired.token"))
                .thenThrow(new io.jsonwebtoken.ExpiredJwtException(null, null, "scaduto"));
        when(response.getWriter()).thenReturn(new PrintWriter(sw));
        when(request.getRequestURI()).thenReturn("/api/test");

        filter.doFilterInternal(request, response, chain);

        verify(response).setHeader("X-Flag-Unauthorized", "true");
        verify(response).setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        verify(chain, never()).doFilter(any(), any());
    }
}
