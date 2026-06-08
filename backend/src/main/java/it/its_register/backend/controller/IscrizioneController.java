package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.AggiornaStatoIscrizioneRequest;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.service.definition.IscrizioneService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Controller per la gestione degli stati delle iscrizioni.
 */
@Tag(name = "Iscrizioni", description = "Iscrizione e gestione studenti nelle edizioni")
@RestController
@RequestMapping("/api/iscrizioni")
@RequiredArgsConstructor
public class IscrizioneController {

    private final IscrizioneService iscrizioneService;

    /**
     * Aggiorna lo stato di un'iscrizione (RITIRATO, TRASFERITO, COMPLETATO).
     *
     * @param id      l'ID dell'iscrizione
     * @param request il nuovo stato e l'eventuale motivazione
     * @return l'iscrizione aggiornata
     */
    @Operation(summary = "Aggiorna lo stato di un'iscrizione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Stato iscrizione aggiornato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Iscrizione non trovata"),
        @ApiResponse(responseCode = "409", description = "Transizione di stato non consentita")
    })
    @PatchMapping("/{id}/stato")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<IscrizioneEdizioneResponse> aggiornaStato(
            @PathVariable Long id,
            @Valid @RequestBody AggiornaStatoIscrizioneRequest request) {
        return ResponseEntity.ok(iscrizioneService.aggiornaStato(id, request));
    }
}
