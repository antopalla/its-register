package it.its_register.backend.websocket;

import it.its_register.backend.security.JwtService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.messaging.converter.MappingJackson2MessageConverter;
import org.springframework.messaging.simp.stomp.*;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.springframework.web.socket.WebSocketHttpHeaders;
import org.springframework.web.socket.client.standard.StandardWebSocketClient;
import org.springframework.web.socket.messaging.WebSocketStompClient;
import org.testcontainers.containers.PostgreSQLContainer;

import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test di integrazione per JwtChannelInterceptor: verifica che la connessione
 * WebSocket STOMP sia consentita solo con JWT valido.
 * <p>
 * Container PostgreSQL singleton (static initializer) per evitare
 * stop/restart di @Testcontainers che causa CannotCreateTransaction e timeout.
 * </p>
 */
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class JwtChannelInterceptorTest {

    /** Container singleton: avviato una volta per JVM, non si ferma tra classi di test. */
    static final PostgreSQLContainer<?> POSTGRES;

    static {
        POSTGRES = new PostgreSQLContainer<>("postgres:16")
                .withDatabaseName("its_register_ws_test")
                .withUsername("test")
                .withPassword("test");
        POSTGRES.start();
    }

    @DynamicPropertySource
    static void registerProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.datasource.url",      POSTGRES::getJdbcUrl);
        registry.add("spring.datasource.username", POSTGRES::getUsername);
        registry.add("spring.datasource.password", POSTGRES::getPassword);
    }

    @LocalServerPort int port;
    @Autowired JwtService jwtService;

    private WebSocketStompClient stompClient;

    @BeforeEach
    void setUp() {
        stompClient = new WebSocketStompClient(new StandardWebSocketClient());
        stompClient.setMessageConverter(new MappingJackson2MessageConverter());
    }

    @Test
    @DisplayName("CONNECT | JWT valido | connessione stabilita correttamente")
    void testConnect_JwtValido_ConnessioneStabilitaCorrettamente() throws Exception {
        // setup — genera un token di test con la chiave configurata in application.properties di test
        org.springframework.security.core.userdetails.User user =
                new org.springframework.security.core.userdetails.User(
                        "tutor_test", "pass", List.of());
        String token = jwtService.generaAccessToken(
                Map.of("ruolo", "TUTOR", "uid", 2L, "mail", "tutor@test.it",
                       "mustChangePassword", false), user);

        StompHeaders headers = new StompHeaders();
        headers.add("Authorization", "Bearer " + token);

        // call — passa il JWT come STOMP connect headers (non come URI variable)
        // Firma corretta: connectAsync(url, httpHandshakeHeaders, stompConnectHeaders, handler)
        StompSession session = stompClient
                .connectAsync(
                        "ws://localhost:" + port + "/ws",
                        (WebSocketHttpHeaders) null,
                        headers,
                        new StompSessionHandlerAdapter() {})
                .get(15, TimeUnit.SECONDS);

        // assert
        assertTrue(session.isConnected());
        session.disconnect();
    }

    @Test
    @DisplayName("CONNECT | senza JWT | connessione rifiutata dall'interceptor")
    void testConnect_SenzaJwt_ConnessioneRifiutataDallInterceptor() {
        // call + assert — senza header Authorization il connect deve fallire o timeout
        assertThrows(Exception.class, () ->
                stompClient.connectAsync("ws://localhost:" + port + "/ws",
                        new StompSessionHandlerAdapter() {})
                        .get(3, TimeUnit.SECONDS));
    }
}
