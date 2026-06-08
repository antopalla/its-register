package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.dto.response.ImportResultResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.service.definition.ImportazioneService;
import it.its_register.backend.service.definition.UtenteService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.Paths;
import java.util.List;

/**
 * Controller per la gestione degli utenti (CRUD, import massivo, credenziali).
 */
@Tag(name = "Utenti", description = "Gestione anagrafica utenti e ruoli")
@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UtenteController {

    @Value("${storage.credentials.base-directory:./uploads/credentials/}")
    private String credentialsDir;

    private final UtenteService      utenteService;
    private final ImportazioneService importazioneService;

    /**
     * Restituisce tutti gli utenti attivi (ADMIN: tutti; TUTOR: sola lettura per dashboard).
     *
     * @return lista di utenti
     */
    @Operation(summary = "Restituisce tutti gli utenti attivi")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista utenti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'TUTOR')")
    public ResponseEntity<List<UtenteResponse>> ottieni() {
        return ResponseEntity.ok(utenteService.ottieniTutti());
    }

    /**
     * Restituisce tutti gli utenti inclusi i disattivati — usato dalla GestioneUtenti (USR-02).
     *
     * @return lista di tutti gli utenti (attivi e disattivati)
     */
    @Operation(summary = "Restituisce tutti gli utenti inclusi i disattivati")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista completa utenti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato")
    })
    @GetMapping("/all")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<UtenteResponse>> ottieniTuttiAdmin() {
        return ResponseEntity.ok(utenteService.ottieniTuttiInclusoDisattivi());
    }

    /**
     * Restituisce la lista di utenti contattabili via chat per l'utente autenticato,
     * filtrata dalla matrice di ruolo (CHAT-RUOLO-01).
     *
     * @return lista di utenti contattabili
     */
    @Operation(summary = "Restituisce gli utenti contattabili via chat dall'utente corrente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista contatti chat"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido")
    })
    @GetMapping("/contatti-chat")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<List<UtenteResponse>> contattiChat() {
        return ResponseEntity.ok(utenteService.contattiChat());
    }

    /**
     * Crea un nuovo utente generando username e password temporanea.
     *
     * @param request i dati del nuovo utente
     * @return il DTO con downloadUrl per le credenziali
     */
    @Operation(summary = "Crea un nuovo utente generando username e password temporanea")
    @ApiResponses({
        @ApiResponse(responseCode = "201", description = "Utente creato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "409", description = "Username o email già esistente")
    })
    @PostMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<CredenzialDownloadResponse> crea(@Valid @RequestBody UtenteRequest request) {
        return new ResponseEntity<>(utenteService.crea(request), HttpStatus.CREATED);
    }

    /**
     * Aggiorna i dati anagrafici di un utente esistente.
     *
     * @param id      l'ID dell'utente
     * @param request i nuovi dati
     * @return il DTO aggiornato
     */
    @Operation(summary = "Aggiorna i dati anagrafici di un utente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Utente aggiornato"),
        @ApiResponse(responseCode = "400", description = "Dati non validi"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Utente non trovato")
    })
    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<UtenteResponse> aggiorna(@PathVariable Long id,
                                                    @Valid @RequestBody UtenteRequest request) {
        return ResponseEntity.ok(utenteService.aggiorna(id, request));
    }

    /**
     * Disattiva un utente (soft-delete).
     *
     * @param id l'ID dell'utente da disattivare
     * @return 204 No Content
     */
    @Operation(summary = "Disattiva un utente (soft-delete)")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Utente disattivato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Utente non trovato")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        utenteService.elimina(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Importa utenti massivamente da file XLSX siciliafse1420.
     * Rileva automaticamente il tipo di template dal nome del foglio.
     * HTTP 422 se ci sono errori nelle righe del file; 200 se solo avvertimenti (righe saltate).
     *
     * @param file       il file XLSX (Elenco Personale o Elenco Partecipanti)
     * @param edizioneId (opzionale) ID edizione — obbligatorio per Partecipanti, ignorato per Personale
     * @return il riepilogo con totale, importati, errori e avvertimenti
     */
    @Operation(summary = "Importa utenti massivamente da file XLSX")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Import completato con eventuali avvertimenti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "422", description = "File contiene righe con errori bloccanti")
    })
    @PostMapping("/import")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ImportResultResponse> importa(
            @RequestParam("file") MultipartFile file,
            @RequestParam(required = false) Long edizioneId) {
        ImportResultResponse result = importazioneService.importa(file, edizioneId);
        if (result.getErrori() != null && !result.getErrori().isEmpty()) {
            return ResponseEntity.unprocessableEntity().body(result);
        }
        return ResponseEntity.ok(result);
    }

    /**
     * Download del file .txt con le credenziali di un singolo utente.
     * Disponibile per 24 ore dalla creazione.
     *
     * @param id l'ID dell'utente
     * @return il file .txt come risorsa
     */
    @Operation(summary = "Download del file credenziali di un singolo utente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "File credenziali scaricato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "File credenziali non trovato o scaduto")
    })
    @GetMapping("/{id}/credenziali")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<org.springframework.core.io.Resource> downloadCredenziali(
            @PathVariable Long id) {
        String nomeFile = id + "_credenziali.txt";
        org.springframework.core.io.Resource resource =
                new org.springframework.core.io.FileSystemResource(
                        Paths.get(credentialsDir).resolve(nomeFile).toFile());
        return ResponseEntity.ok()
                .header("Content-Disposition", "attachment; filename=\"" + nomeFile + "\"")
                .contentType(org.springframework.http.MediaType.TEXT_PLAIN)
                .body(resource);
    }

    /**
     * Scarica lo ZIP con le credenziali generate dall'import massivo identificato da {@code jobId}.
     * Il file è disponibile finché non viene eliminato dallo scheduler {@code PuliziaCredenzialiScheduler}.
     *
     * @param jobId l'identificativo dell'import (incluso in {@code zipUrl} della risposta import)
     * @return lo ZIP come risorsa binaria
     * @throws ResourceNotFoundException se il file non esiste (già scaduto o jobId non valido)
     */
    @Operation(summary = "Scarica lo ZIP delle credenziali generate da un import massivo")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "ZIP credenziali scaricato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "ZIP non trovato (scaduto o jobId non valido)")
    })
    @GetMapping("/import/zip/{jobId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<org.springframework.core.io.Resource> downloadImportZip(
            @PathVariable String jobId) {
        if (!jobId.matches("[a-zA-Z0-9\\-]+")) {
            throw new ResourceNotFoundException("ZIP credenziali non trovato per job: " + jobId);
        }
        String nomeFile = "import-" + jobId + ".zip";
        org.springframework.core.io.Resource resource =
                new org.springframework.core.io.FileSystemResource(
                        Paths.get(credentialsDir).resolve(nomeFile).toFile());
        if (!resource.exists()) {
            throw new ResourceNotFoundException("ZIP credenziali non trovato per job: " + jobId);
        }
        return ResponseEntity.ok()
                .header("Content-Disposition", "attachment; filename=\"" + nomeFile + "\"")
                .contentType(org.springframework.http.MediaType.APPLICATION_OCTET_STREAM)
                .body(resource);
    }
}
