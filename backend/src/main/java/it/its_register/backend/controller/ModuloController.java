package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.ModuloRequest;
import it.its_register.backend.dto.response.GateValutazioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.ValutazioneAulaPreviewResponse;
import it.its_register.backend.pattern.template.AbstractDocumentoGenerator;
import it.its_register.backend.service.definition.ModuloService;
import it.its_register.backend.model.TipoDocumento;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * Controller per la gestione dei moduli didattici.
 * Espone anche la generazione dei documenti di chiusura modulo (Template Method).
 */
@Tag(name = "Moduli", description = "Gestione moduli didattici delle edizioni")
@RestController
@RequestMapping("/api/moduli")
@RequiredArgsConstructor
public class ModuloController {

    private final ModuloService                                         moduloService;
    private final Map<String, AbstractDocumentoGenerator>              generatori;

    @Operation(summary = "Restituisce tutti i moduli didattici")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista moduli"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN','TUTOR')")
    public ResponseEntity<List<ModuloResponse>> ottieni() {
        return ResponseEntity.ok(moduloService.ottieniTutti());
    }

    @Operation(summary = "Crea un nuovo modulo didattico")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Modulo creato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ModuloResponse> crea(@Valid @RequestBody ModuloRequest request) {
        return new ResponseEntity<>(moduloService.crea(request), HttpStatus.CREATED);
    }

    @Operation(summary = "Aggiorna un modulo didattico esistente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Modulo aggiornato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Modulo non trovato")
    })
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ModuloResponse> aggiorna(@PathVariable Long id,
                                                    @Valid @RequestBody ModuloRequest request) {
        return ResponseEntity.ok(moduloService.aggiorna(id, request));
    }

    @Operation(summary = "Elimina un modulo didattico")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Modulo eliminato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Modulo non trovato")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        moduloService.elimina(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Genera un documento di chiusura modulo (Template Method pattern).
     * Il tipo determina quale generator viene usato.
     *
     * @param id         l'ID del modulo
     * @param tipo       DICHIARAZIONE | PROGRAMMA_DIDATTICO | VALUTAZIONE_AULA
     * @param edizioneId l'ID dell'edizione (per ancorare la lista studenti)
     * @return il file PDF generato
     */
    @Operation(summary = "Genera un documento PDF di chiusura modulo")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "PDF generato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato o docente non assegnato al modulo"),
        @ApiResponse(responseCode = "404", description = "Modulo o edizione non trovata")
    })
    @PostMapping("/{id}/doc-chiusura")
    @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfModuloInEdizione(#id, #edizioneId)")
    public ResponseEntity<byte[]> generaDocumento(
            @PathVariable Long id,
            @RequestParam TipoDocumento tipo,
            @RequestParam Long edizioneId) {
        String beanName = switch (tipo) {
            case DICHIARAZIONE       -> "dichiarazioneDocenteGenerator";
            case PROGRAMMA_DIDATTICO -> "programmaDidatticoGenerator";
            case VALUTAZIONE_AULA    -> "valutazioneAulaGenerator";
        };

        AbstractDocumentoGenerator generator = generatori.get(beanName);
        if (generator == null) {
            throw new it.its_register.backend.exception.ResourceNotFoundException(
                    "Generator", beanName);
        }
        byte[] pdf = generator.generate(id, edizioneId);

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"" + tipo.name().toLowerCase() + "_modulo_" + id + ".pdf\"")
                .contentType(MediaType.APPLICATION_PDF)
                .body(pdf);
    }

    /**
     * Verifica il gate di completamento ore per la scheda valutazione studente.
     * Restituisce lo stato del gate: se sbloccata, le ore completate e quelle richieste.
     *
     * @param id         l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @return GateValutazioneResponse con sbloccata, oreCompletate, oreRichieste
     */
    @Operation(summary = "Verifica il gate di completamento ore per la scheda valutazione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Stato gate valutazione"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato o docente non assegnato al modulo"),
        @ApiResponse(responseCode = "404", description = "Modulo o edizione non trovata")
    })
    @GetMapping("/{id}/valutazione-gate")
    @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfModuloInEdizione(#id, #edizioneId)")
    public ResponseEntity<GateValutazioneResponse> verificaGate(
            @PathVariable Long id,
            @RequestParam Long edizioneId) {
        return ResponseEntity.ok(moduloService.verificaGateValutazione(id, edizioneId));
    }

    /**
     * Restituisce l'anteprima della scheda valutazione aula per un modulo/edizione.
     * Ogni riga contiene studenteId, nome, cognome, votoInItinere, votoFinale e percentualePresenze.
     * Il riepilogo contiene le medie di voto finale e presenze dell'intera classe.
     *
     * @param id         l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @return ValutazioneAulaPreviewResponse con rows e riepilogo
     */
    @Operation(summary = "Restituisce l'anteprima della scheda valutazione aula")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Anteprima valutazione aula"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato o docente non assegnato al modulo"),
        @ApiResponse(responseCode = "404", description = "Modulo o edizione non trovata")
    })
    @GetMapping("/{id}/valutazione-aula-preview")
    @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfModuloInEdizione(#id, #edizioneId)")
    public ResponseEntity<ValutazioneAulaPreviewResponse> anteprimaAula(
            @PathVariable Long id,
            @RequestParam Long edizioneId) {
        return ResponseEntity.ok(moduloService.ottieniAnteprimaAulaValutazione(id, edizioneId));
    }

    /**
     * Genera il PDF della scheda di valutazione per un singolo studente.
     * Include i voti (IN_ITINERE, FINALE, note) e la percentuale di presenze.
     *
     * @param id         l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @param studenteId l'ID dello studente
     * @return il file PDF generato
     */
    @Operation(summary = "Genera il PDF della scheda di valutazione per un singolo studente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "PDF scheda studente generato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato o docente non assegnato al modulo"),
        @ApiResponse(responseCode = "404", description = "Modulo, edizione o studente non trovato")
    })
    @GetMapping("/{id}/scheda-studente-pdf")
    @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfModuloInEdizione(#id, #edizioneId)")
    public ResponseEntity<byte[]> schedaStudentePdf(
            @PathVariable Long id,
            @RequestParam Long edizioneId,
            @RequestParam Long studenteId) {
        byte[] pdf = moduloService.generaSchedaStudentePdf(id, edizioneId, studenteId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"scheda_studente_" + studenteId + "_modulo_" + id + ".pdf\"")
                .contentType(MediaType.APPLICATION_PDF)
                .body(pdf);
    }
}
