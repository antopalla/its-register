package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.MessageRequest;
import it.its_register.backend.dto.request.StoricoRequest;
import it.its_register.backend.dto.response.StoricoResponse;
import it.its_register.backend.service.definition.ChatService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.messaging.handler.annotation.DestinationVariable;
import org.springframework.messaging.handler.annotation.MessageExceptionHandler;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.annotation.SendToUser;
import org.springframework.messaging.simp.annotation.SubscribeMapping;
import org.springframework.stereotype.Controller;

import java.security.Principal;

/**
 * Controller WebSocket STOMP per la chat in tempo reale.
 * <p>
 * L'autenticazione è già garantita dal {@code JwtChannelInterceptor} al CONNECT:
 * il Principal è disponibile in ogni handler.
 * </p>
 * <p>
 * Storico iniziale: usa {@code @SubscribeMapping} — la risposta è inviata
 * DURANTE il processing dello stesso frame SUBSCRIBE, bypassando il broker.
 * Nessuna race condition possibile tra SUBSCRIBE e un successivo SEND separato.
 * Storico reconnect (incrementale): usa {@code @MessageMapping} + {@code @SendToUser}.
 * </p>
 */
@Tag(name = "Chat", description = "Messaggistica in tempo reale tra utenti")
@Slf4j
@Controller
@RequiredArgsConstructor
public class ChatController {

    private final ChatService chatService;

    /**
     * Riceve un messaggio dal client, lo persiste su DB e fa broadcast
     * su /topic/chat/{conversazioneId} a tutti i partecipanti connessi.
     */
    @org.springframework.messaging.handler.annotation.MessageMapping("/chat.send")
    public void inviaMessaggio(@Payload MessageRequest request, Principal principal) {
        log.debug("[CHAT] inviaMessaggio: conv={} user={}", request.conversazioneId(), principal.getName());
        chatService.inviaMessaggio(request, principal.getName());
    }

    /**
     * Caricamento iniziale storico — risponde direttamente al subscriber.
     * <p>
     * Il client Flutter si sottoscrive a {@code /app/chat/storico/{conversazioneId}}.
     * Spring processa il frame SUBSCRIBE, invoca questo handler nello stesso thread
     * e invia la risposta direttamente alla sessione WebSocket (clientOutboundChannel)
     * SENZA passare per il broker. La sottoscrizione è per definizione già attiva
     * nel momento in cui la risposta viene inviata --> race condition eliminata.
     * </p>
     */
    @SubscribeMapping("/chat/storico/{conversazioneId}")
    public StoricoResponse storicoAlSubscribe(
            @DestinationVariable Long conversazioneId,
            Principal principal) {
        log.debug("[CHAT] @SubscribeMapping storico: conv={} user={}", conversazioneId, principal.getName());
        StoricoResponse resp = chatService.storico(
                new StoricoRequest(conversazioneId, null), principal.getName());
        log.debug("[CHAT] @SubscribeMapping storico: returning {} messaggi", resp.messaggi().size());
        return resp;
    }

    /**
     * Storico incrementale al reconnect WebSocket.
     * Usato solo per recuperare i messaggi mancati durante la disconnessione.
     * La risposta viene inviata solo al client richiedente su /user/queue/storico.
     */
    @org.springframework.messaging.handler.annotation.MessageMapping("/chat.storico")
    @SendToUser("/queue/storico")
    public StoricoResponse storico(@Payload StoricoRequest request, Principal principal) {
        log.debug("[CHAT] @MessageMapping storico: request={} user={}", request, principal.getName());
        StoricoResponse resp = chatService.storico(request, principal.getName());
        log.debug("[CHAT] @MessageMapping storico: returning {} messaggi", resp.messaggi().size());
        return resp;
    }

    /**
     * Gestisce le eccezioni sollevate durante la comunicazione WebSocket.
     */
    @MessageExceptionHandler
    @SendToUser("/queue/errors")
    public String gestisciErrore(Exception exception) {
        log.warn("[CHAT] Errore WebSocket: {}", exception.getMessage(), exception);
        return "Errore: " + exception.getMessage();
    }
}
