package it.its_register.backend.security;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Unit test per JwtService: generazione token, estrazione claim e validazione.
 */
class JwtServiceTest {

    private JwtService jwtService;

    // Secret Base64 valido per HS256 (256 bit)
    private static final String SECRET =
            "dGVzdFNlY3JldEtleUZvckpXVFRlc3RpbmdPbmx5Tm90Rm9yUHJvZHVjdGlvbg==";

    @BeforeEach
    void setUp() {
        jwtService = new JwtService(SECRET, 900000L, 604800000L);
    }

    @Test
    @DisplayName("generaAccessToken | claims e user validi | token contiene i claim corretti")
    void testGeneraAccessToken_ClaimsEUserValidi_TokenContieneIClaimCorretti() {
        UserDetails user = User.withUsername("tutor_test").password("x").roles("TUTOR").build();
        Map<String, Object> claims = Map.of(
                "ruolo", "TUTOR",
                "uid", 5L,
                "mail", "tutor@test.it",
                "mustChangePassword", false
        );

        String token = jwtService.generaAccessToken(claims, user);

        assertNotNull(token);
        assertEquals("tutor_test", jwtService.estraiUsername(token));
        assertEquals("TUTOR", jwtService.estraiRuolo(token));
        assertEquals(5L, jwtService.estraiUserId(token));
        assertEquals("tutor@test.it", jwtService.estraiEmail(token));
        assertFalse(jwtService.estraiMustChangePassword(token));
    }

    @Test
    @DisplayName("generaRefreshToken | user valido | token valido per l'username")
    void testGeneraRefreshToken_UserValido_TokenValidoPerUsername() {
        UserDetails user = User.withUsername("admin_test").password("x").roles("ADMIN").build();

        String token = jwtService.generaRefreshToken(user);

        assertNotNull(token);
        assertEquals("admin_test", jwtService.estraiUsername(token));
    }

    @Test
    @DisplayName("isTokenValido | token appena emesso | restituisce true")
    void testIsTokenValido_TokenAppenaEmesso_RestitoisceTrue() {
        UserDetails user = User.withUsername("docente").password("x").roles("DOCENTE").build();
        String token = jwtService.generaRefreshToken(user);

        assertTrue(jwtService.isTokenValido(token, "docente"));
    }

    @Test
    @DisplayName("isTokenValido | username diverso dal token | restituisce false")
    void testIsTokenValido_UsernameDiversoDalToken_RestituisceFalse() {
        UserDetails user = User.withUsername("user1").password("x").roles("TUTOR").build();
        String token = jwtService.generaRefreshToken(user);

        assertFalse(jwtService.isTokenValido(token, "user2"));
    }

    @Test
    @DisplayName("isTokenScaduto | token appena emesso | restituisce false")
    void testIsTokenScaduto_TokenAppenaEmesso_RestituisceFalse() {
        UserDetails user = User.withUsername("u").password("x").roles("TUTOR").build();
        String token = jwtService.generaRefreshToken(user);

        assertFalse(jwtService.isTokenScaduto(token));
    }

    @Test
    @DisplayName("estraiMustChangePassword | claim true nel token | restituisce true")
    void testEstraiMustChangePassword_ClaimTrueNelToken_RestitoisceTrue() {
        UserDetails user = User.withUsername("primo").password("x").roles("STUDENTE").build();
        Map<String, Object> claims = Map.of(
                "ruolo", "STUDENTE", "uid", 1L, "mail", "p@test.it",
                "mustChangePassword", true
        );
        String token = jwtService.generaAccessToken(claims, user);

        assertTrue(jwtService.estraiMustChangePassword(token));
    }

    @Test
    @DisplayName("isTokenValido | firma con chiave diversa | restituisce false")
    void testIsTokenValido_FirmaConChiaveDiversa_RestituisceFalse() {
        JwtService altroService = new JwtService(
                "YWx0cm9TZWNyZXRLZXlEaXZlcnNvUGVySVRTUmVnaXN0ZXI=",
                900000L, 604800000L);
        UserDetails user = User.withUsername("u").password("x").roles("TUTOR").build();
        String tokenConAltroSecret = altroService.generaRefreshToken(user);

        assertFalse(jwtService.isTokenValido(tokenConAltroSecret, "u"));
    }
}
