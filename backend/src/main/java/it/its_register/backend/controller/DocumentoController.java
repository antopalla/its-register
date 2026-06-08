package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.response.DocumentoResponse;
import it.its_register.backend.service.definition.DocumentoService;
import lombok.RequiredArgsConstructor;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.Paths;
import java.nio.charset.StandardCharsets;
import java.util.List;

/**
 * Controller per l'upload e il download dei documenti.
 */
@Tag(name = "Documenti", description = "Caricamento e download documenti allegati alle lezioni")
@RestController
@RequestMapping("/api/documenti")
@RequiredArgsConstructor
public class DocumentoController {

    private final DocumentoService documentoService;

    /**
     * Upload di un documento allegato a una lezione (DOCENTE proprietario) o a un modulo (TUTOR).
     * <p>
     * Il DOCENTE può caricare solo su lezioni di cui è docente del modulo.
     * Il TUTOR può caricare su qualsiasi lezione/modulo del registro.
     * </p>
     *
     * @param file      il file da caricare
     * @param lezioneId ID della lezione (richiesto per DOCENTE, opzionale per TUTOR)
     * @param moduloId  ID del modulo (opzionale)
     * @return il DTO del documento creato, status 202
     */
    @Operation(summary = "Carica un documento allegato a una lezione o modulo")
    @ApiResponses({
        @ApiResponse(responseCode = "202", description = "Documento accettato per l'upload"),
        @ApiResponse(responseCode = "400", description = "File non valido o parametri mancanti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Docente non assegnato alla lezione o ruolo non autorizzato"),
        @ApiResponse(responseCode = "413", description = "File supera la dimensione massima consentita (50 MB)")
    })
    @PostMapping("/upload")
    @PreAuthorize("hasRole('TUTOR') or (hasRole('DOCENTE') and #lezioneId != null and @sec.isDocenteOfLezione(#lezioneId))")
    public ResponseEntity<DocumentoResponse> upload(
            @RequestParam("file") MultipartFile file,
            @RequestParam(required = false) Long lezioneId,
            @RequestParam(required = false) Long moduloId) {
        return new ResponseEntity<>(documentoService.upload(file, lezioneId, moduloId), HttpStatus.ACCEPTED);
    }

    /**
     * Scarica un documento. Il semaforo nel service limita a 5 download paralleli
     * per file per proteggere il filesystem.
     *
     * @param id l'ID del documento
     * @return il file in streaming
     */
    @Operation(summary = "Scarica un documento per ID")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "File in streaming"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Accesso al documento non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Documento non trovato")
    })
    @GetMapping("/{id}/download")
    @PreAuthorize("@sec.canAccessDocumento(#id)")
    public ResponseEntity<Resource> download(@PathVariable Long id) {
        String filePath = documentoService.download(id);
        Resource resource = new FileSystemResource(filePath);
        String nomeFile   = Paths.get(filePath).getFileName().toString();
        String safeName = nomeFile.replaceAll("[\"\\r\\n]", "_");

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"" + safeName + "\"; " +
                        "filename*=UTF-8''" + java.net.URLEncoder.encode(safeName, StandardCharsets.UTF_8))
                .contentType(MediaType.APPLICATION_OCTET_STREAM)
                .body(resource);
    }

    /**
     * Elimina un documento caricato su una lezione o modulo.
     * Attualmente disponibile al solo TUTOR per la gestione dei materiali dalla vista Documenti.
     *
     * @param id l'ID del documento
     * @return 204 No Content
     */
    @Operation(summary = "Elimina un documento")
    @ApiResponses({
        @ApiResponse(responseCode = "204", description = "Documento eliminato"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Documento non trovato")
    })
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('TUTOR')")
    public ResponseEntity<Void> elimina(@PathVariable Long id) {
        documentoService.elimina(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Restituisce i documenti allegati a una lezione — DOCENTE proprietario.
     * Usato dal frontend per precaricare i materiali esistenti all'apertura della schermata.
     *
     * @param lezioneId l'ID della lezione
     * @return lista dei documenti caricati per quella lezione
     */
    @Operation(summary = "Restituisce i documenti allegati a una lezione (DOCENTE proprietario)")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista documenti"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Docente non assegnato alla lezione"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata")
    })
    @GetMapping("/lezione/{lezioneId}")
    @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfLezione(#lezioneId)")
    public ResponseEntity<List<DocumentoResponse>> ottieniPerLezione(@PathVariable Long lezioneId) {
        return ResponseEntity.ok(documentoService.ottieniPerLezione(lezioneId));
    }

    /**
     * Restituisce i soli documenti DISPONIBILI allegati a una lezione.
     * Accessibile ai ruoli che possono vedere i materiali della lezione:
     * STUDENTE iscritto, DOCENTE proprietario del modulo, TUTOR e ADMIN.
     *
     * @param lezioneId l'ID della lezione
     * @return lista dei documenti in stato DISPONIBILE per quella lezione
     */
    @Operation(summary = "Restituisce i materiali disponibili di una lezione")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Lista materiali disponibili"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Accesso alla lezione non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Lezione non trovata")
    })
    @GetMapping("/lezione/{lezioneId}/materiali")
    @PreAuthorize("@sec.canAccessMaterialiLezione(#lezioneId)")
    public ResponseEntity<List<DocumentoResponse>> ottieniMaterialiLezione(@PathVariable Long lezioneId) {
        return ResponseEntity.ok(documentoService.ottieniMaterialiLezione(lezioneId));
    }
}
