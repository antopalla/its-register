package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.CircolareRequest;
import it.its_register.backend.dto.response.CircolareResponse;
import it.its_register.backend.service.definition.CircolareService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la pubblicazione e la lettura delle circolari.
 */
@Tag(name = "Circolari", description = "Pubblicazione e ricezione circolari ai destinatari")
@RestController
@RequestMapping("/api/circolari")
@RequiredArgsConstructor
public class CircolareController {

    private final CircolareService circolareService;

    /**
     * Pubblica una nuova circolare con destinatari configurabili.
     *
     * @param request titolo, corpo, priorità e lista destinatari
     * @return la circolare pubblicata con status 201
     */
    @Operation(summary = "Pubblica una nuova circolare con destinatari configurabili")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Circolare pubblicata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @PostMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<CircolareResponse> pubblica(@Valid @RequestBody CircolareRequest request) {
        return new ResponseEntity<>(circolareService.pubblica(request), HttpStatus.CREATED);
    }

    /**
     * Restituisce le circolari visibili all'utente autenticato,
     * filtrate in base al ruolo, all'edizione e all'user id.
     *
     * @return lista di circolari visibili
     */
    @Operation(summary = "Restituisce le circolari visibili all'utente autenticato")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista circolari"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido")
    })
    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<List<CircolareResponse>> ottieni() {
        return ResponseEntity.ok(circolareService.ottieniVisibili());
    }
}
