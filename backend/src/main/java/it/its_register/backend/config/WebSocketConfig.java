package it.its_register.backend.config;

import it.its_register.backend.security.JwtChannelInterceptor;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Configuration;
import org.springframework.messaging.simp.config.ChannelRegistration;
import org.springframework.messaging.simp.config.MessageBrokerRegistry;
import org.springframework.web.socket.config.annotation.EnableWebSocketMessageBroker;
import org.springframework.web.socket.config.annotation.StompEndpointRegistry;
import org.springframework.web.socket.config.annotation.WebSocketMessageBrokerConfigurer;

/**
 * Configurazione WebSocket STOMP per la chat in tempo reale e le notifiche push.
 * <p>
 * Scelte architetturali:
 * <ul>
 *   <li>Broker in-memory — sufficiente per il contesto ITS, nessuna dipendenza esterna</li>
 *   <li>Prefix {@code /app} per i messaggi inviati dal client (es. /app/chat.send)</li>
 *   <li>Prefix {@code /topic} per broadcast (es. /topic/chat/{id})</li>
 *   <li>Prefix {@code /user} necessario per convertAndSendToUser() su
 *       /user/queue/notifiche e /user/queue/storico</li>
 *   <li>JWT validato al CONNECT STOMP dal {@link JwtChannelInterceptor}</li>
 *   <li>Serializzazione date: {@code MessageResponse.timestamp} è {@code String} (ISO-8601)
 *       nel DTO — nessuna dipendenza dalla configurazione Jackson del message converter.</li>
 * </ul>
 * </p>
 */
@Configuration
@EnableWebSocketMessageBroker
@RequiredArgsConstructor
public class WebSocketConfig implements WebSocketMessageBrokerConfigurer {

    private final JwtChannelInterceptor jwtChannelInterceptor;

    @Override
    public void registerStompEndpoints(StompEndpointRegistry registry) {
        registry.addEndpoint("/ws")
                .setAllowedOriginPatterns("*");
        registry.setPreserveReceiveOrder(true);
    }

    @Override
    public void configureMessageBroker(MessageBrokerRegistry registry) {
        registry.setApplicationDestinationPrefixes("/app");
        registry.enableSimpleBroker("/topic", "/user");

        registry.setUserDestinationPrefix("/user");
        registry.setPreservePublishOrder(true);
    }

    @Override
    public void configureClientInboundChannel(ChannelRegistration registration) {
        registration.interceptors(jwtChannelInterceptor);
    }
}
