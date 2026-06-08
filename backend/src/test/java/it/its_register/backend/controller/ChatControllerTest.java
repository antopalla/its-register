package it.its_register.backend.controller;

import it.its_register.backend.dto.request.MessageRequest;
import it.its_register.backend.dto.request.StoricoRequest;
import it.its_register.backend.dto.response.StoricoResponse;
import it.its_register.backend.service.definition.ChatService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.security.Principal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per ChatController (WebSocket STOMP): invocazione diretta dei metodi
 * poiché il controller usa @MessageMapping/@SubscribeMapping (non MockMvc HTTP).
 */
@ExtendWith(MockitoExtension.class)
class ChatControllerTest {

    @Mock private ChatService chatService;
    @InjectMocks private ChatController chatController;

    private Principal mockPrincipal(String username) {
        Principal p = mock(Principal.class);
        when(p.getName()).thenReturn(username);
        return p;
    }

    @Test
    @DisplayName("inviaMessaggio | messaggio valido | delega a chatService con username corretto")
    void testInviaMessaggio_MessaggioValido_DelegaAChatServiceConUsernameCorretto() {
        MessageRequest req = new MessageRequest(1L, "Ciao!");
        Principal principal = mockPrincipal("tutor_test");

        chatController.inviaMessaggio(req, principal);

        verify(chatService).inviaMessaggio(eq(req), eq("tutor_test"));
    }

    @Test
    @DisplayName("storicoAlSubscribe | subscribe a conversazione | restituisce StoricoResponse corretto")
    void testStoricoAlSubscribe_SubscribeAConversazione_RestituitoStoricoResponseCorretto() {
        StoricoResponse storicoResp = new StoricoResponse(1L, List.of(), false);
        when(chatService.storico(any(), eq("tutor_test"))).thenReturn(storicoResp);
        Principal principal = mockPrincipal("tutor_test");

        StoricoResponse result = chatController.storicoAlSubscribe(1L, principal);

        assertNotNull(result);
        assertEquals(1L, result.conversazioneId());
        verify(chatService).storico(argThat(r -> r.conversazioneId().equals(1L)), eq("tutor_test"));
    }

    @Test
    @DisplayName("storico | richiesta incrementale | delega a chatService con username corretto")
    void testStorico_RichiestaIncrementale_DelegaAChatServiceConUsernameCorretto() {
        StoricoRequest req = new StoricoRequest(1L, 5L);
        StoricoResponse storicoResp = new StoricoResponse(1L, List.of(), false);
        when(chatService.storico(eq(req), eq("studente_test"))).thenReturn(storicoResp);
        Principal principal = mockPrincipal("studente_test");

        StoricoResponse result = chatController.storico(req, principal);

        assertNotNull(result);
        verify(chatService).storico(req, "studente_test");
    }

    @Test
    @DisplayName("gestisciErrore | eccezione runtime | restituisce messaggio di errore formattato")
    void testGestisciErrore_EccezioneRuntime_RestituitoMessaggioErroreFormattato() {
        Exception e = new RuntimeException("Connessione interrotta");

        String result = chatController.gestisciErrore(e);

        assertTrue(result.contains("Connessione interrotta"),
                "Il messaggio di errore deve contenere il testo dell'eccezione");
    }
}
