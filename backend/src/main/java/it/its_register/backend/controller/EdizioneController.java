package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.AggiornaMontOreRequest;
import it.its_register.backend.dto.request.DocenteModuloRequest;
import it.its_register.backend.dto.request.EdizioneRequest;
import it.its_register.backend.dto.request.IscrizioneRequest;
import it.its_register.backend.dto.response.DocenteConTotaleOreResponse;
import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.service.definition.EdizioneService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la gestione delle edizioni del corso.
 */
@Tag(name = "Edizioni", description = "Gestione edizioni corso e loro ciclo di vita")
@RestController
@RequestMapping("/api/edizioni")
@RequiredArgsConstructor
public class EdizioneController {

    private final EdizioneService edizioneService;

    @Operation(summary = "Restituisce tutte le edizioni")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista edizioni"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN','TUTOR','DOCENTE','STUDENTE')")
    public ResponseEntity<List<EdizioneResponse>> ottieni() {
        return ResponseEntity.ok(edizioneService.ottieniTutte());
    }

    @Operation(summary = "Crea una nuova edizione del corso")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Edizione creata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<EdizioneResponse> crea(@Valid @RequestBody EdizioneRequest request) {
        return new ResponseEntity<>(edizioneService.crea(request), HttpStatus.CREATED);
    }

    @Operation(summary = "Aggiorna i dati di un'edizione esistente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Edizione aggiornata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<EdizioneResponse> aggiorna(@PathVariable Long id,
                                                      @Valid @RequestBody EdizioneRequest request) {
        return ResponseEntity.ok(edizioneService.aggiorna(id, request));
    }

    @Operation(summary = "Elimina un'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Edizione eliminata"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        edizioneService.elimina(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Iscrive uno studente a un'edizione (crea IscrizioneEdizione ATTIVA).
     *
     * @param id      l'ID dell'edizione
     * @param request lo studenteId da iscrivere
     * @return l'iscrizione creata con status 201
     */
    @Operation(summary = "Iscrive uno studente a un'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Iscrizione creata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione o studente non trovato"),
        @ApiResponse(responseCode = "409", description = "Studente già iscritto all'edizione")
    })
    @PostMapping("/{id}/iscrizioni")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<IscrizioneEdizioneResponse> iscriviStudente(
            @PathVariable Long id,
            @Valid @RequestBody IscrizioneRequest request) {
        return new ResponseEntity<>(edizioneService.iscriviStudente(id, request), HttpStatus.CREATED);
    }

    /**
     * Assegna un docente a un modulo nell'edizione.
     *
     * @param id      l'ID dell'edizione
     * @param request docenteId, moduloId e oreAssegnate
     * @return l'assegnazione creata con status 201
     */
    @Operation(summary = "Assegna un docente a un modulo nell'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Assegnazione docente-modulo creata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione, docente o modulo non trovato"),
        @ApiResponse(responseCode = "409", description = "Docente già assegnato a questo modulo nell'edizione")
    })
    @PostMapping("/{id}/docente-modulo")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DocenteModuloResponse> assegnaDocente(
            @PathVariable Long id,
            @Valid @RequestBody DocenteModuloRequest request) {
        return new ResponseEntity<>(edizioneService.assegnaDocente(id, request), HttpStatus.CREATED);
    }

    /**
     * Restituisce i moduli associati all'edizione tramite DocenteModulo.
     *
     * @param id l'ID dell'edizione
     * @return lista di moduli associati
     */
    @Operation(summary = "Restituisce i moduli associati all'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista moduli"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @GetMapping("/{id}/moduli")
    @PreAuthorize("hasAnyRole('ADMIN','TUTOR','DOCENTE')")
    public ResponseEntity<List<ModuloResponse>> ottieniModuli(@PathVariable Long id) {
        return ResponseEntity.ok(edizioneService.ottieniModuli(id));
    }

    /**
     * Restituisce tutte le iscrizioni di un'edizione.
     *
     * @param id l'ID dell'edizione
     * @return lista di iscrizioni
     */
    @Operation(summary = "Restituisce tutte le iscrizioni di un'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista iscrizioni"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @GetMapping("/{id}/iscrizioni")
    @PreAuthorize("hasAnyRole('ADMIN','TUTOR','DOCENTE')")
    public ResponseEntity<List<IscrizioneEdizioneResponse>> ottieniIscrizioni(@PathVariable Long id) {
        return ResponseEntity.ok(edizioneService.ottieniIscrizioni(id));
    }

    /**
     * Restituisce tutte le assegnazioni docente-modulo dell'edizione (tab Panoramica).
     *
     * @param id l'ID dell'edizione
     * @return lista di assegnazioni con docente, modulo e ore assegnate
     */
    @Operation(summary = "Restituisce le assegnazioni docente-modulo dell'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista assegnazioni"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @GetMapping("/{id}/assignments")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<DocenteModuloResponse>> ottieniAssignments(@PathVariable Long id) {
        return ResponseEntity.ok(edizioneService.ottieniAssignments(id));
    }

    /**
     * Aggiorna le ore assegnate per un'assegnazione docente-modulo (form modifica ore).
     *
     * @param id           l'ID dell'edizione
     * @param assignmentId l'ID dell'assegnazione DocenteModulo
     * @param request      il nuovo valore ore_assegnate
     * @return l'assegnazione aggiornata
     */
    @Operation(summary = "Aggiorna le ore assegnate per un'assegnazione docente-modulo")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Ore assegnate aggiornate"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione o assegnazione non trovata")
    })
    @PutMapping("/{id}/assignments/{assignmentId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<DocenteModuloResponse> aggiornaOreAssegnate(
            @PathVariable Long id,
            @PathVariable Long assignmentId,
            @Valid @RequestBody AggiornaMontOreRequest request) {
        return ResponseEntity.ok(edizioneService.aggiornaOreAssegnate(id, assignmentId, request));
    }

    /**
     * Restituisce gli studenti iscritti attivamente all'edizione (tab Studenti).
     *
     * @param id l'ID dell'edizione
     * @return lista di studenti con stato iscrizione ATTIVA
     */
    @Operation(summary = "Restituisce gli studenti iscritti attivamente all'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista studenti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @GetMapping("/{id}/studenti")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<UtenteResponse>> ottieniStudentiEdizione(@PathVariable Long id) {
        return ResponseEntity.ok(edizioneService.ottieniStudentiEdizione(id));
    }

    /**
     * Restituisce i docenti assegnati all'edizione con il totale delle ore (tab Docenti).
     * Un docente appare una sola volta, con la somma di tutte le sue ore per questa edizione.
     *
     * @param id l'ID dell'edizione
     * @return lista di docenti con totale ore assegnate
     */
    @Operation(summary = "Restituisce i docenti assegnati all'edizione con totale ore")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista docenti con ore"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione non trovata")
    })
    @GetMapping("/{id}/docenti")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<DocenteConTotaleOreResponse>> ottieniDocentiConOre(@PathVariable Long id) {
        return ResponseEntity.ok(edizioneService.ottieniDocentiConOre(id));
    }
}
