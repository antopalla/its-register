package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.VotoRequest;
import it.its_register.backend.dto.response.VotoResponse;
import it.its_register.backend.service.definition.VotoService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la gestione dei voti.
 */
@Tag(name = "Voti", description = "Registrazione e consultazione voti degli studenti")
@RestController
@RequestMapping("/api/voti")
@RequiredArgsConstructor
public class VotoController {

    private final VotoService votoService;

    /**
     * Inserisce un voto — solo il docente assegnato al modulo specificato.
     * La verifica ownership avviene tramite modulo + iscrizione dello studente
     * a un'edizione assegnata al docente corrente.
     *
     * @param request studenteId, moduloId, valore, tipo, note
     * @return il voto inserito con status 201
     */
    @Operation(summary = "Inserisce un voto per uno studente in un modulo")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Voto inserito"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Docente non assegnato al modulo o ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Studente o modulo non trovato"),
        @ApiResponse(responseCode = "409", description = "Voto dello stesso tipo già presente per questo studente e modulo")
    })
    @PostMapping
    @PreAuthorize("hasRole('DOCENTE') and @sec.canInsertVoto(#request.moduloId, #request.studenteId)")
    public ResponseEntity<VotoResponse> inserisci(@Valid @RequestBody VotoRequest request) {
        return new ResponseEntity<>(votoService.inserisci(request), HttpStatus.CREATED);
    }

    /**
     * Restituisce tutti i voti di uno studente.
     *
     * @param id l'ID dello studente
     * @return lista di voti
     */
    @Operation(summary = "Restituisce tutti i voti di uno studente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista voti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato o studente diverso dall'utente corrente"),
        @ApiResponse(responseCode = "404", description = "Studente non trovato")
    })
    @GetMapping("/studente/{id}")
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR', 'DOCENTE') or (hasRole('STUDENTE') and @sec.isCurrentUser(#id))")
    public ResponseEntity<List<VotoResponse>> ottieniPerStudente(@PathVariable Long id) {
        return ResponseEntity.ok(votoService.ottieniPerStudente(id));
    }
}
