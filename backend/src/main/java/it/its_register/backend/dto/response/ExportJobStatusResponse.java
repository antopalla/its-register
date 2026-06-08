package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Risposta dell'endpoint GET /api/exports/{jobId}/status.
 * <p>
 * Usata come fallback REST al reconnect WebSocket: il canale principale
 * di aggiornamento è la notifica push STOMP su {@code /topic/export/{jobId}}.
 * </p>
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ExportJobStatusResponse {

    private String jobId;
    private String stato;

    /** Popolato solo quando stato = ERROR. */
    private String errore;

    /** Popolato solo quando stato = DONE. */
    private LocalDateTime dataCompletamento;
}
