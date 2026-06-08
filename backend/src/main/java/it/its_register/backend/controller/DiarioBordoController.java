package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.DiarioBordoRequest;
import it.its_register.backend.dto.request.ValidaDiarioBordoRequest;
import it.its_register.backend.dto.response.DiarioBordoResponse;
import it.its_register.backend.dto.response.TutorAzDiarioEntryResponse;
import it.its_register.backend.service.definition.DiarioBordoService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per il diario di bordo degli studenti in stage.
 */
@Tag(name = "Diario di Bordo", description = "Compilazione e consultazione diari di bordo stage")
@RestController
@RequestMapping("/api/diario-bordo")
@RequiredArgsConstructor
public class DiarioBordoController {

    private final DiarioBordoService diarioBordoService;

    /**
     * Inserisce una voce nel diario — solo studenti di anno 2 con stage attivo.
     * Lo stage richiesto deve appartenere allo studente autenticato.
     *
     * @param stageId l'ID dello stage corrente
     * @param request data, attività, orari
     * @return la voce creata con status 201
     */
    @Operation(summary = "Inserisce una voce nel diario di bordo dello stage")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Voce diario creata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Stage non appartiene allo studente corrente"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @PostMapping
    @PreAuthorize("hasRole('STUDENTE') and @sec.isCurrentStudentOfActiveStage(#stageId)")
    public ResponseEntity<DiarioBordoResponse> crea(@RequestParam Long stageId,
                                                     @Valid @RequestBody DiarioBordoRequest request) {
        return new ResponseEntity<>(diarioBordoService.crea(stageId, request), HttpStatus.CREATED);
    }

    /**
     * Restituisce le voci del diario dello studente autenticato.
     * Lo stage richiesto deve appartenere allo studente autenticato.
     *
     * @param stageId l'ID dello stage
     * @return lista di voci
     */
    @Operation(summary = "Restituisce le voci del diario dello studente autenticato")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista voci diario"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Stage non appartiene allo studente corrente"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @GetMapping("/mio")
    @PreAuthorize("hasRole('STUDENTE') and @sec.isCurrentStudentOfActiveStage(#stageId)")
    public ResponseEntity<List<DiarioBordoResponse>> ottieniMio(@RequestParam Long stageId) {
        return ResponseEntity.ok(diarioBordoService.ottieniPerStage(stageId));
    }

    /**
     * Restituisce le voci del diario di uno stage assegnato al tutor aziendale corrente.
     * Le voci in attesa di validazione sono ordinate per prime.
     *
     * @param stageId l'ID dello stage
     * @return lista di voci tutor-oriented
     */
    @Operation(summary = "Restituisce le voci del diario di uno stage (vista Tutor Aziendale)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista voci diario per tutor aziendale"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Stage non assegnato al tutor corrente"),
        @ApiResponse(responseCode = "404", description = "Stage non trovato")
    })
    @GetMapping("/tutor-aziendale")
    @PreAuthorize("hasRole('TUTOR_AZ') and @sec.isTutorOfStage(#stageId)")
    public ResponseEntity<List<TutorAzDiarioEntryResponse>> ottieniPerTutorAziendale(@RequestParam Long stageId) {
        return ResponseEntity.ok(diarioBordoService.ottieniPerStageTutorAziendale(stageId));
    }

    /**
     * Valida una voce del diario — solo il tutor aziendale assegnato allo stage.
     * La verifica di ownership avviene tramite SpEL @sec.isTutorOf(#id).
     *
     * @param id      l'ID della voce del diario
     * @param request osservazioni opzionali del tutor
     * @return la voce validata
     */
    @Operation(summary = "Valida una voce del diario di bordo")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Voce validata"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Voce non appartiene a uno stage del tutor corrente"),
        @ApiResponse(responseCode = "404", description = "Voce diario non trovata"),
        @ApiResponse(responseCode = "409", description = "Voce già validata")
    })
    @PatchMapping("/{id}/valida")
    @PreAuthorize("hasRole('TUTOR_AZ') and @sec.isTutorOf(#id)")
    public ResponseEntity<DiarioBordoResponse> valida(@PathVariable Long id,
                                                       @Valid @RequestBody ValidaDiarioBordoRequest request) {
        return ResponseEntity.ok(diarioBordoService.valida(id, request));
    }
}
