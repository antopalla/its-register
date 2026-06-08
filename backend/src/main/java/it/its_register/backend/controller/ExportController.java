package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.dto.response.ExportFileResult;
import it.its_register.backend.dto.response.ExportJobResponse;
import it.its_register.backend.dto.response.ExportJobStatusResponse;
import it.its_register.backend.service.definition.ExportService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Controller per la gestione degli export asincroni siciliafse1420.
 * Usa il pattern Command: POST avvia il job (202) e restituisce il jobId;
 * al completamento il worker pubblica una notifica push STOMP su
 * {@code /topic/export/{jobId}} — il client non effettua polling.
 * GET /status rimane disponibile come fallback al reconnect WebSocket.
 * GET /download scarica il file quando lo stato è DONE.
 */
@Tag(name = "Export", description = "Generazione asincrona di report XLSX e PDF")
@RestController
@RequestMapping("/api/exports")
@RequiredArgsConstructor
public class ExportController {

    private final ExportService exportService;

    /**
     * Avvia un export asincrono e restituisce immediatamente il jobId.
     * Al completamento il worker pubblica una notifica push STOMP su
     * {@code /topic/export/{jobId}}: il client si sottoscrive al topic
     * prima che l'elaborazione termini.
     *
     * @param request tipo export, edizione, mese/anno
     * @return il jobId con stato PENDING — HTTP 202 Accepted
     */
    @Operation(summary = "Avvia un job di export asincrono e restituisce il jobId")
    @ApiResponses({
        @ApiResponse(responseCode = "202", description = "Job avviato, in attesa di elaborazione"),
        @ApiResponse(responseCode = "400", description = "Parametri export non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ExportJobResponse> avvia(@Valid @RequestBody ExportRequest request) {
        return new ResponseEntity<>(exportService.avvia(request), HttpStatus.ACCEPTED);
    }

    /**
     * Restituisce lo stato corrente del job (PENDING/RUNNING/DONE/ERROR).
     *
     * @param jobId l'UUID del job
     * @return il DTO con stato e informazioni di completamento
     */
    @Operation(summary = "Restituisce lo stato corrente di un job di export")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Stato job"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Job non trovato")
    })
    @GetMapping("/{jobId}/status")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ExportJobStatusResponse> stato(@PathVariable String jobId) {
        return ResponseEntity.ok(exportService.stato(jobId));
    }

    /**
     * Scarica il file prodotto da un job in stato DONE.
     *
     * @param jobId l'UUID del job completato
     * @return il file XLSX in streaming
     */
    @Operation(summary = "Scarica il file prodotto da un job di export completato")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "File export scaricato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Job non trovato o non ancora completato"),
        @ApiResponse(responseCode = "409", description = "Job non in stato DONE")
    })
    @GetMapping("/{jobId}/download")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Resource> download(@PathVariable String jobId) {
        ExportFileResult result = exportService.download(jobId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"" + result.nomeFile() + "\"")
                .contentType(MediaType.parseMediaType(result.mimeType()))
                .body(result.resource());
    }
}
