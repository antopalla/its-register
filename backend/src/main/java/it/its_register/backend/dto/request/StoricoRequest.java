package it.its_register.backend.dto.request;

/**
 * DTO per la richiesta dello storico messaggi al reconnect.
 * Il client invia l'id dell'ultimo messaggio ricevuto;
 * il server risponde con tutti i messaggi successivi.
 */
public record StoricoRequest(
        Long conversazioneId,
        Long ultimoMessaggioId
) {}
