package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.PresenzaStageRequest;
import it.its_register.backend.dto.request.StageRequest;
import it.its_register.backend.dto.request.AggiornaStageRequest;
import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.dto.response.PresenzaStageResponse;
import it.its_register.backend.dto.response.StageDetailResponse;
import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.dto.response.TutorAzDashboardResponse;
import it.its_register.backend.model.StatoStage;
import it.its_register.backend.service.definition.StageService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Controller per la gestione degli stage.
 */
@Tag(name = "Stage", description = "Gestione tirocini, presenze stage e diario di bordo")
@RestController
@RequestMapping("/api/stage")
@RequiredArgsConstructor
public class StageController {

    private final StageService stageService;

    /**
     * Restituisce gli stage visibili all'utente corrente.
     * TUTOR_AZ --> stage assegnati a sé. STUDENTE --> stage propri. ADMIN --> tutti.
     */
    @Operation(summary = "Restituisce gli stage visibili all'utente corrente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista stage"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR_AZ', 'STUDENTE')")
    public ResponseEntity<java.util.List<StageResponse>> ottieniMiei() {
        return ResponseEntity.ok(stageService.ottieniMiei());
    }

    /**
     * Restituisce i contatori operativi della dashboard Tutor Aziendale.
     */
    @Operation(summary = "Restituisce i contatori della dashboard Tutor Aziendale")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Dashboard tutor aziendale"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping("/tutor-aziendale/dashboard")
    @PreAuthorize("hasRole('TUTOR_AZ')")
    public ResponseEntity<TutorAzDashboardResponse> ottieniDashboardTutorAziendale() {
        return ResponseEntity.ok(stageService.ottieniDashboardTutorAziendale());
    }

    /**
     * Restituisce il dettaglio di uno stage assegnato al tutor aziendale corrente.
     */
    @Operation(summary = "Restituisce il dettaglio di uno stage (Tutor Aziendale)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Dettaglio stage"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Stage non assegnato al tutor corrente"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @GetMapping("/{id}/dettaglio")
    @PreAuthorize("hasRole('TUTOR_AZ') and @sec.isTutorOfStage(#id)")
    public ResponseEntity<StageDetailResponse> ottieniDettaglioTutorAziendale(@PathVariable Long id) {
        return ResponseEntity.ok(stageService.ottieniDettaglioTutorAziendale(id));
    }

    /**
     * Crea un nuovo stage per uno studente.
     *
     * @param request studenteId, aziendaId, tutorAziendaleId, date, ore
     * @return lo stage creato con status 201
     */
    @Operation(summary = "Crea un nuovo stage per uno studente")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Stage creato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Studente, azienda o tutor aziendale non trovato")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<StageResponse> crea(@Valid @RequestBody StageRequest request) {
        return new ResponseEntity<>(stageService.crea(request), HttpStatus.CREATED);
    }

    /**
     * Aggiorna i dettagli di uno stage (date, ore, tutor aziendale).
     *
     * @param id      l'ID dello stage
     * @param request i nuovi dati
     * @return lo stage aggiornato
     */
    @Operation(summary = "Aggiorna i dettagli di uno stage")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Stage aggiornato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @PatchMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<StageResponse> aggiorna(@PathVariable Long id,
                                                   @Valid @RequestBody AggiornaStageRequest request) {
        return ResponseEntity.ok(stageService.aggiorna(id, request));
    }

    /**
     * Aggiorna lo stato dello stage (COMPLETATO, INTERROTTO).
     *
     * @param id         l'ID dello stage
     * @param nuovoStato il nuovo stato
     * @return lo stage aggiornato
     */
    @Operation(summary = "Aggiorna lo stato di uno stage (COMPLETATO, INTERROTTO)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Stato stage aggiornato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato"),
        @ApiResponse(responseCode = "409", description = "Transizione di stato non consentita")
    })
    @PatchMapping("/{id}/stato")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<StageResponse> aggiornaStato(@PathVariable Long id,
                                                        @RequestParam StatoStage nuovoStato) {
        return ResponseEntity.ok(stageService.aggiornaStato(id, nuovoStato));
    }

    /**
     * Restituisce tutte le presenze registrate per uno stage (ordinate per data decrescente).
     *
     * @param id l'ID dello stage
     * @return lista delle presenze
     */
    @Operation(summary = "Restituisce le presenze registrate per uno stage")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista presenze stage"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Stage non assegnato al tutor corrente"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @GetMapping("/{id}/presenze")
    @PreAuthorize("hasRole('TUTOR_AZ') and @sec.isTutorOfStage(#id)")
    public ResponseEntity<java.util.List<PresenzaStageResponse>> ottieniPresenze(@PathVariable Long id) {
        return ResponseEntity.ok(stageService.ottieniPresenze(id));
    }

    /**
     * Firma una presenza giornaliera — solo il tutor aziendale.
     *
     * @param id      l'ID dello stage
     * @param request data, orari ingresso/uscita, note
     * @return la presenza creata con status 201
     */
    @Operation(summary = "Firma una presenza giornaliera dello stage")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Presenza firmata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato"),
        @ApiResponse(responseCode = "409", description = "Presenza per quella data già registrata")
    })
    @PostMapping("/{id}/presenze")
    @PreAuthorize("hasRole('TUTOR_AZ')")
    public ResponseEntity<FirmaPresenzaStageResponse> firmaPresenza(
            @PathVariable Long id,
            @Valid @RequestBody PresenzaStageRequest request) {
        return new ResponseEntity<>(stageService.firmaPresenza(id, request), HttpStatus.CREATED);
    }

    /**
     * Elimina uno stage. Rimuove lo studente dalla chat stage del TUTOR_AZ.
     * Se è l'ultimo studente nel gruppo, elimina l'intera chat in cascade.
     *
     * @param id l'ID dello stage da eliminare
     * @return 204 No Content
     */
    @Operation(summary = "Elimina uno stage e rimuove lo studente dalla chat associata")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Stage eliminato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        stageService.elimina(id);
        return ResponseEntity.noContent().build();
    }
}
