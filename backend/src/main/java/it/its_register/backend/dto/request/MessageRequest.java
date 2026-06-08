package it.its_register.backend.dto.request;

/**
 * DTO per l'invio di un messaggio in chat via STOMP su /app/chat.send.
 * Java record — immutabile, nessuna validazione @Valid (gestita nel ChatService).
 */
public record MessageRequest(
        Long conversazioneId,
        String testo
) {}
