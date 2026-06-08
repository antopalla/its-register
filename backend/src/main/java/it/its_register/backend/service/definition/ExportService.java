package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.dto.response.ExportFileResult;
import it.its_register.backend.dto.response.ExportJobResponse;
import it.its_register.backend.dto.response.ExportJobStatusResponse;

/**
 * Servizio per la gestione degli export asincroni siciliafse1420.
 */
public interface ExportService {

    /**
     * Avvia un export asincrono: crea il job su DB (PENDING), accoda il Command.
     * Risponde subito con il jobId — al completamento il worker pubblica la
     * notifica push STOMP su {@code /topic/export/{jobId}}.
     *
     * @return il DTO con jobId e stato PENDING (HTTP 202 Accepted)
     */
    ExportJobResponse avvia(ExportRequest request);

    /**
     * Restituisce lo stato corrente del job (PENDING/RUNNING/DONE/ERROR).
     */
    ExportJobStatusResponse stato(String jobId);

    /**
     * Restituisce il file prodotto da un job in stato DONE per lo streaming.
     *
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il job non esiste o non è DONE
     */
    ExportFileResult download(String jobId);
}
