package it.its_register.backend.dto.response;

import java.util.List;

/**
 * Risposta alla richiesta di storico messaggi al reconnect.
 */
public record StoricoResponse(
        Long conversazioneId,
        List<MessageResponse> messaggi,
        boolean hasMore
) {}
