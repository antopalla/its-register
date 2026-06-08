package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta immediata all'avvio di un export — HTTP 202 Accepted.
 * Il client usa il jobId per iscriversi al topic STOMP
 * {@code /topic/export/{jobId}} e ricevere la notifica push di completamento.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ExportJobResponse {

    private String jobId;
    private String stato; // sempre PENDING alla creazione
}
