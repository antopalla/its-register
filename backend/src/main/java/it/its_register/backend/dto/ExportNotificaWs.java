package it.its_register.backend.dto;

import lombok.Builder;
import lombok.Value;

/**
 * Payload della notifica WebSocket inviata al completamento di un job di export.
 * <p>
 * Pubblicata sul topic STOMP {@code /topic/export/{jobId}} sia in caso di successo
 * ({@code stato=DONE}) sia di errore ({@code stato=ERROR}).
 * Il campo {@link #errore} è valorizzato solo quando {@code stato=ERROR}.
 * </p>
 */
@Value
@Builder
public class ExportNotificaWs {

    /** Identificativo univoco del job (UUID). */
    String jobId;

    /**
     * Stato terminale del job: {@code DONE} oppure {@code ERROR}.
     * Corrisponde al valore testuale di {@link it.its_register.backend.model.StatoExport}.
     */
    String stato;

    /** Messaggio di errore; {@code null} se {@code stato=DONE}. */
    String errore;
}
