package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.AziendaRequest;
import it.its_register.backend.dto.response.AziendaDetailResponse;
import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.service.definition.AziendaService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la gestione delle aziende ospitanti.
 */
@Tag(name = "Aziende", description = "Gestione aziende partner per stage e tirocini")
@RestController
@RequestMapping("/api/aziende")
@RequiredArgsConstructor
public class AziendaController {

    private final AziendaService aziendaService;

    @Operation(summary = "Restituisce la lista di tutte le aziende")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista aziende"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<AziendaResponse>> ottieni() {
        return ResponseEntity.ok(aziendaService.ottieniTutte());
    }

    /**
     * Restituisce il dettaglio di un'azienda con tutor aziendali e stage.
     *
     * @param id l'ID dell'azienda
     * @return il DTO di dettaglio
     */
    @Operation(summary = "Restituisce il dettaglio di un'azienda con tutor aziendali e stage")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Dettaglio azienda"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Azienda non trovata")
    })
    @GetMapping("/{id}/dettaglio")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<AziendaDetailResponse> ottieniDettaglio(@PathVariable Long id) {
        return ResponseEntity.ok(aziendaService.ottieniDettaglio(id));
    }

    @Operation(summary = "Crea una nuova azienda")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Azienda creata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "409", description = "Azienda con stessa ragione sociale già esistente")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<AziendaResponse> crea(@Valid @RequestBody AziendaRequest request) {
        return new ResponseEntity<>(aziendaService.crea(request), HttpStatus.CREATED);
    }

    @Operation(summary = "Aggiorna i dati di un'azienda esistente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Azienda aggiornata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Azienda non trovata")
    })
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<AziendaResponse> aggiorna(@PathVariable Long id,
                                                      @Valid @RequestBody AziendaRequest request) {
        return ResponseEntity.ok(aziendaService.aggiorna(id, request));
    }

    @Operation(summary = "Elimina un'azienda")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Azienda eliminata"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Azienda non trovata")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        aziendaService.elimina(id);
        return ResponseEntity.noContent().build();
    }
}
