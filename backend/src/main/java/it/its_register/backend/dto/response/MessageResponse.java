package it.its_register.backend.dto.response;

/**
 * Risposta per un singolo messaggio di chat.
 * Java record — dati immutabili, nessun builder necessario.
 * <p>
 * {@code timestamp} è serializzato come stringa ISO-8601 ({@code "2026-05-20T10:30:00"})
 * per evitare dipendenze dalla configurazione Jackson del message converter WebSocket.
 * La formattazione avviene nel mapper tramite {@code DateTimeFormatter.ISO_LOCAL_DATE_TIME}.
 * </p>
 */
public record MessageResponse(
        Long id,
        Long conversazioneId,
        Long mittenteId,
        String mittenteUsername,
        String testo,
        String timestamp,
        boolean letto
) {}
