package it.its_register.backend.security;

import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.JwtException;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.lang.NonNull;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.List;

/**
 * Filtro JWT per l'autenticazione stateless delle request REST.
 * <p>
 * Intercetta ogni request, estrae il token dall'header Authorization,
 * valida la firma e la scadenza, poi costruisce il {@link JwtUserPrincipal}
 * dai claim — senza alcuna query al DB. Il principal viene posto nel
 * {@code SecurityContextHolder} e rimane valido per tutta la durata della request.
 * </p>
 * <p>
 * Se il token è scaduto o non valido, la response riceve header
 * {@code X-Flag-Unauthorized: true} con status 401 — il frontend Flutter
 * usa questo segnale per fare logout immediato.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtService jwtService;

    @Override
    protected void doFilterInternal(
            @NonNull HttpServletRequest request,
            @NonNull HttpServletResponse response,
            @NonNull FilterChain filterChain) throws ServletException, IOException {

        String authHeader = request.getHeader("Authorization");

        // Nessun header Authorization — request pubblica o errore del client
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            filterChain.doFilter(request, response);
            return;
        }

        String token = authHeader.substring(7);

        try {
            String username = jwtService.estraiUsername(token);

            // Procede solo se il SecurityContext è ancora vuoto per questa request
            if (username != null && SecurityContextHolder.getContext().getAuthentication() == null) {
                if (jwtService.isTokenValido(token, username)) {
                    String ruolo  = jwtService.estraiRuolo(token);
                    Long   userId = jwtService.estraiUserId(token);
                    String email  = jwtService.estraiEmail(token);

                    JwtUserPrincipal principal = new JwtUserPrincipal(
                            userId, username, ruolo, email,
                            List.of(new SimpleGrantedAuthority("ROLE_" + ruolo))
                    );

                    UsernamePasswordAuthenticationToken authToken =
                            new UsernamePasswordAuthenticationToken(
                                    principal, null, principal.getAuthorities());
                    authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                    SecurityContextHolder.getContext().setAuthentication(authToken);
                }
            }

        } catch (ExpiredJwtException e) {
            log.warn("Token JWT scaduto per request {}: {}", request.getRequestURI(), e.getMessage());
            scriviRispostaUnauthorized(response, "Token scaduto");
            return;

        } catch (JwtException e) {
            log.warn("Token JWT non valido per request {}: {}", request.getRequestURI(), e.getMessage());
            scriviRispostaUnauthorized(response, "Token non valido");
            return;
        }

        filterChain.doFilter(request, response);
    }

    private void scriviRispostaUnauthorized(HttpServletResponse response, String messaggio)
            throws IOException {
        response.setHeader("X-Flag-Unauthorized", "true");
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        response.setContentType("application/json");
        response.getWriter().write("{\"message\":\"" + messaggio + "\"}");
    }
}
