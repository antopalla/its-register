package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.ConversazioneRequest;
import it.its_register.backend.dto.request.PartecipanteRequest;
import it.its_register.backend.dto.response.ConversazioneResponse;
import it.its_register.backend.service.definition.ConversazioneService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller per la gestione delle conversazioni di chat.
 */
@Tag(name = "Conversazioni", description = "Gestione conversazioni e partecipanti")
@RestController
@RequestMapping("/api/conversazioni")
@RequiredArgsConstructor
public class ConversazioneController {

    private final ConversazioneService conversazioneService;

    /**
     * Restituisce le conversazioni dell'utente autenticato.
     *
     * @return lista di conversazioni a cui l'utente partecipa
     */
    @Operation(summary = "Restituisce le conversazioni dell'utente autenticato")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista conversazioni"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido")
    })
    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<List<ConversazioneResponse>> ottieni() {
        return ResponseEntity.ok(conversazioneService.ottieniMie());
    }

    /**
     * Crea una nuova conversazione diretta o di gruppo.
     * STUDENTE può creare solo conversazioni DIRETTE con TUTOR o TUTOR_AZ
     * (il service layer verifica il ruolo specifico tramite isRoleAllowed).
     * DOCENTE può creare conversazioni DIRETTE.
     *
     * @param request tipo, nome (per gruppi) e lista partecipanti
     * @return la conversazione creata o esistente con status 200
     */
    @Operation(summary = "Crea una nuova conversazione diretta o di gruppo")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Conversazione creata o recuperata (se già esistente)"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Combinazione di ruoli non consentita per la conversazione")
    })
    @PostMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR', 'TUTOR_AZ', 'DOCENTE', 'STUDENTE')")
    public ResponseEntity<ConversazioneResponse> crea(@Valid @RequestBody ConversazioneRequest request) {
        return ResponseEntity.ok(conversazioneService.crea(request));
    }

    /**
     * Aggiunge un partecipante a una conversazione di gruppo.
     * Solo ADMIN_GRUPPO della conversazione può aggiungere partecipanti.
     *
     * @param id      l'ID della conversazione
     * @param request l'utenteId da aggiungere
     * @return la conversazione aggiornata
     */
    @Operation(summary = "Aggiunge un partecipante a una conversazione di gruppo")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Partecipante aggiunto"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Conversazione o utente non trovato"),
        @ApiResponse(responseCode = "409", description = "Utente già partecipante alla conversazione")
    })
    @PostMapping("/{id}/partecipanti")
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<ConversazioneResponse> aggiungiPartecipante(
            @PathVariable Long id,
            @Valid @RequestBody PartecipanteRequest request) {
        return ResponseEntity.ok(conversazioneService.aggiungiPartecipante(id, request));
    }

    /**
     * Elimina una conversazione DIRETTA. Solo i partecipanti possono eliminarla.
     * Le conversazioni di gruppo non sono eliminabili.
     *
     * @param id l'ID della conversazione
     * @return 204 No Content
     */
    @Operation(summary = "Elimina una conversazione diretta")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Conversazione eliminata"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Utente non partecipante o conversazione non diretta"),
        @ApiResponse(responseCode = "404", description = "Conversazione non trovata")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        conversazioneService.elimina(id);
        return ResponseEntity.noContent().build();
    }
}
