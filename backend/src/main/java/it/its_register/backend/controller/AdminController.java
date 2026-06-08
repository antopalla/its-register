package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.service.definition.AuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Controller per le operazioni amministrative riservate alla segreteria.
 */
@Tag(name = "Amministrazione", description = "Operazioni riservate all'amministratore di sistema")
@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
public class AdminController {

    private final AuthService authService;

    /**
     * Esegue il reset della password per un utente a partire dalla richiesta
     * di reset. Genera nuove credenziali e restituisce il link per il download
     * del file .txt da consegnare all'utente.
     *
     * @param id l'ID della PasswordResetRequest in stato APERTA
     * @return il DTO con il downloadUrl del file credenziali
     */
    @Operation(summary = "Esegue il reset password da una richiesta di reset aperta")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Password resettata, credenziali pronte per il download"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "403", description = "Ruolo non autorizzato"),
        @ApiResponse(responseCode = "404", description = "Richiesta di reset non trovata o non in stato APERTA")
    })
    @PostMapping("/reset-password/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<CredenzialDownloadResponse> resetPassword(@PathVariable Long id) {
        return ResponseEntity.ok(authService.resetPassword(id));
    }
}
