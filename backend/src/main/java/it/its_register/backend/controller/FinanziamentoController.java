package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.FinanziamentoRequest;
import it.its_register.backend.dto.response.FinanziamentoResponse;
import it.its_register.backend.service.definition.FinanziamentoService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la gestione dei finanziamenti (PNRR, FSE, Regione, Altro).
 */
@Tag(name = "Finanziamenti", description = "Gestione enti finanziatori delle edizioni")
@RestController
@RequestMapping("/api/finanziamenti")
@RequiredArgsConstructor
public class FinanziamentoController {

    private final FinanziamentoService finanziamentoService;

    @Operation(summary = "Restituisce la lista di tutti i finanziamenti")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista finanziamenti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<FinanziamentoResponse>> ottieni() {
        return ResponseEntity.ok(finanziamentoService.ottieniTutti());
    }

    @Operation(summary = "Crea un nuovo ente finanziatore")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Finanziamento creato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "409", description = "Finanziamento con stesso nome già esistente")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<FinanziamentoResponse> crea(@Valid @RequestBody FinanziamentoRequest request) {
        return new ResponseEntity<>(finanziamentoService.crea(request), HttpStatus.CREATED);
    }

    @Operation(summary = "Aggiorna un ente finanziatore esistente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Finanziamento aggiornato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Finanziamento non trovato")
    })
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<FinanziamentoResponse> aggiorna(@PathVariable Long id,
                                                            @Valid @RequestBody FinanziamentoRequest request) {
        return ResponseEntity.ok(finanziamentoService.aggiorna(id, request));
    }

    @Operation(summary = "Elimina un ente finanziatore")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Finanziamento eliminato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Finanziamento non trovato")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        finanziamentoService.elimina(id);
        return ResponseEntity.noContent().build();
    }
}
