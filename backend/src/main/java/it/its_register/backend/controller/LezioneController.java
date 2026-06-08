package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.FirmaLezioneRequest;
import it.its_register.backend.dto.request.ArgomentoRequest;
import it.its_register.backend.dto.request.LezioneRequest;
import it.its_register.backend.dto.response.AssenzaResponse;
import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.dto.response.LezioniStatsResponse;
import it.its_register.backend.service.definition.LezioneService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la gestione delle lezioni e del loro ciclo di vita.
 */
@Tag(name = "Lezioni", description = "Gestione lezioni e ciclo di vita (PIANIFICATA --> IN_CORSO --> COMPLETATA)")
@RestController
@RequestMapping("/api/lezioni")
@RequiredArgsConstructor
public class LezioneController {

    private final LezioneService lezioneService;

    /**
     * Restituisce le lezioni di un'edizione.
     *
     * @param edizioneId l'ID dell'edizione
     * @return lista di DTO
     */
    @Operation(summary = "Restituisce le lezioni di un'edizione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista lezioni"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<List<LezioneResponse>> ottieni(@RequestParam Long edizioneId) {
        return ResponseEntity.ok(lezioneService.ottieniPerEdizione(edizioneId));
    }

    /**
     * Restituisce i conteggi delle lezioni per stato per le edizioni attive.
     * Solo ADMIN.
     */
    @Operation(summary = "Restituisce le statistiche lezioni per stato sulle edizioni attive")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Statistiche lezioni"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping("/stats")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<LezioniStatsResponse> statistiche() {
        return ResponseEntity.ok(lezioneService.statisticheLezioni());
    }

    /**
     * Restituisce le lezioni per l'utente corrente — STUDENTE (edizione attiva)
     * o DOCENTE (moduli assegnati). Tutti gli stati inclusi.
     *
     * @return lista di DTO lezioni
     */
    @Operation(summary = "Restituisce le lezioni dell'utente corrente (STUDENTE o DOCENTE)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista lezioni personali"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping("/mie")
    @PreAuthorize("hasAnyRole('STUDENTE','DOCENTE')")
    public ResponseEntity<List<LezioneResponse>> mie() {
        return ResponseEntity.ok(lezioneService.mie());
    }

    /**
     * Crea una nuova lezione in stato PIANIFICATA.
     *
     * @param request dati della lezione
     * @return la lezione creata con status 201
     */
    @Operation(summary = "Crea una nuova lezione in stato PIANIFICATA")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Lezione creata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Edizione o modulo non trovato")
    })
    @PostMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<LezioneResponse> crea(@Valid @RequestBody LezioneRequest request) {
        return new ResponseEntity<>(lezioneService.crea(request), HttpStatus.CREATED);
    }

    /**
     * Modifica una lezione — solo se in stato PIANIFICATA.
     *
     * @param id      l'ID della lezione
     * @param request i nuovi dati
     * @return la lezione aggiornata
     */
    @Operation(summary = "Aggiorna una lezione (solo se PIANIFICATA)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lezione aggiornata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata"),
        @ApiResponse(responseCode = "409", description = "La lezione non è in stato PIANIFICATA")
    })
    @PutMapping("/{id}")
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<LezioneResponse> aggiorna(@PathVariable Long id,
                                                     @Valid @RequestBody LezioneRequest request) {
        return ResponseEntity.ok(lezioneService.aggiorna(id, request));
    }

    /**
     * Elimina una lezione — solo se in stato PIANIFICATA (extra rispetto alla PRD).
     *
     * @param id l'ID della lezione
     * @return 204 No Content
     */
    @Operation(summary = "Elimina una lezione (solo se PIANIFICATA)")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Lezione eliminata"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata"),
        @ApiResponse(responseCode = "409", description = "La lezione non è in stato PIANIFICATA")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        lezioneService.elimina(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Avvia una lezione: transizione PIANIFICATA --> IN_CORSO.
     *
     * @param id l'ID della lezione
     * @return la lezione con stato aggiornato
     */
    @Operation(summary = "Avvia una lezione: PIANIFICATA --> IN_CORSO")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lezione avviata"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata"),
        @ApiResponse(responseCode = "409", description = "La lezione non è in stato PIANIFICATA")
    })
    @PatchMapping("/{id}/avvia")
    @PreAuthorize("hasRole('TUTOR')")
    public ResponseEntity<LezioneResponse> avvia(@PathVariable Long id) {
        return ResponseEntity.ok(lezioneService.avvia(id));
    }

    /**
     * Firma una lezione: transizione IN_CORSO --> COMPLETATA.
     * Registra le assenze e pubblica gli eventi per le notifiche.
     *
     * @param id      l'ID della lezione
     * @param request lista assenze (vuota = tutti presenti)
     * @return la lezione con stato COMPLETATA
     */
    @Operation(summary = "Firma una lezione: IN_CORSO --> COMPLETATA con registrazione assenze")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lezione firmata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata"),
        @ApiResponse(responseCode = "409", description = "La lezione non è in stato IN_CORSO")
    })
    @PatchMapping("/{id}/firma")
    @PreAuthorize("hasRole('TUTOR')")
    public ResponseEntity<LezioneResponse> firma(@PathVariable Long id,
                                                  @Valid @RequestBody FirmaLezioneRequest request) {
        return ResponseEntity.ok(lezioneService.firma(id, request));
    }

    /**
     * Restituisce le assenze registrate per una lezione — TUTOR e ADMIN.
     * Usato dal registro presenze per mostrare il marcatore assenza per studente.
     *
     * @param id l'ID della lezione
     * @return lista di AssenzaResponse per ogni studente assente
     */
    @Operation(summary = "Restituisce le assenze registrate per una lezione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista assenze"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata")
    })
    @GetMapping("/{id}/assenze")
    @PreAuthorize("hasAnyRole('TUTOR', 'ADMIN')")
    public ResponseEntity<List<AssenzaResponse>> assenzePerLezione(@PathVariable Long id) {
        return ResponseEntity.ok(lezioneService.ottieniAssenzePerLezione(id));
    }

    /**
     * Aggiorna solo il campo argomento di una lezione — DOCENTE proprietario.     *
     * @param id      l'ID della lezione
     * @param request il DTO con il nuovo argomento
     * @return la lezione con argomento aggiornato
     */
    @Operation(summary = "Aggiorna l'argomento e gli esercizi di una lezione (solo DOCENTE proprietario)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Argomento aggiornato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Docente non assegnato a questa lezione"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata")
    })
    @PatchMapping("/{id}/argomento")
    @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfLezione(#id)")
    public ResponseEntity<LezioneResponse> aggiornaArgomento(@PathVariable Long id,
                                                              @Valid @RequestBody ArgomentoRequest request) {
        return ResponseEntity.ok(lezioneService.aggiornaArgomento(id, request.getArgomento(), request.getEsercizi()));
    }
}
