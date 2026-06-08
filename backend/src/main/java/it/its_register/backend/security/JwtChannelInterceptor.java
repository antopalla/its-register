package it.its_register.backend.security;

import io.jsonwebtoken.JwtException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.messaging.Message;
import org.springframework.messaging.MessageChannel;
import org.springframework.messaging.simp.stomp.StompCommand;
import org.springframework.messaging.simp.stomp.StompHeaderAccessor;
import org.springframework.messaging.support.ChannelInterceptor;
import org.springframework.messaging.support.MessageHeaderAccessor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * Intercettore STOMP per l'autenticazione WebSocket tramite JWT.
 * <p>
 * Agisce solo sul frame CONNECT: estrae il token dall'header STOMP
 * {@code Authorization: Bearer <token>}, lo valida e imposta il
 * {@link JwtUserPrincipal} come Principal della sessione WebSocket.
 * Il Principal viene propagato automaticamente a tutti i messaggi
 * successivi della stessa sessione.
 * </p>
 * <p>
 * Se il token è assente o non valido al CONNECT, il messaggio viene
 * bloccato (ritorna null) e la connessione non viene stabilita.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class JwtChannelInterceptor implements ChannelInterceptor {

    private final JwtService jwtService;

    @Override
    public Message<?> preSend(Message<?> message, MessageChannel channel) {
        StompHeaderAccessor accessor =
                MessageHeaderAccessor.getAccessor(message, StompHeaderAccessor.class);

        if (accessor == null) {
            return message;
        }

        // Valida il JWT solo al momento della connessione STOMP
        if (StompCommand.CONNECT.equals(accessor.getCommand())) {
            String authHeader = accessor.getFirstNativeHeader("Authorization");

            if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                log.warn("Tentativo di connessione WebSocket senza header Authorization");
                return null; // blocca la connessione
            }

            String token = authHeader.substring(7);

            try {
                String username = jwtService.estraiUsername(token);

                if (!jwtService.isTokenValido(token, username)) {
                    log.warn("Token JWT non valido al CONNECT WebSocket");
                    return null;
                }

                String ruolo  = jwtService.estraiRuolo(token);
                Long   userId = jwtService.estraiUserId(token);
                String email  = jwtService.estraiEmail(token);

                JwtUserPrincipal principal = new JwtUserPrincipal(
                        userId, username, ruolo, email,
                        List.of(new SimpleGrantedAuthority("ROLE_" + ruolo))
                );

                // Il Principal viene propagato a tutti i messaggi della sessione
                accessor.setUser(new UsernamePasswordAuthenticationToken(
                        principal, null, principal.getAuthorities()));

                log.debug("Connessione WebSocket autenticata per utente: {}", username);

            } catch (JwtException e) {
                log.warn("Token JWT non valido al CONNECT WebSocket: {}", e.getMessage());
                return null;
            }
        }

        return message;
    }
}
