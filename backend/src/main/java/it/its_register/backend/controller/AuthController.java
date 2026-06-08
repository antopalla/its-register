package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.request.*;
import it.its_register.backend.dto.response.LoginResponse;
import it.its_register.backend.service.definition.AuthService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Controller per l'autenticazione e la gestione delle credenziali utente.
 */
@Tag(name = "Autenticazione", description = "Login, registrazione, refresh token e reset password")
@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    /**
     * Autentica un utente e restituisce i token JWT.
     *
     * @param request username e password
     * @return access token, refresh token e flag mustChangePassword
     */
    @Operation(summary = "Autentica un utente e restituisce i token JWT")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Login riuscito, token restituiti"),
        @ApiResponse(responseCode = "400", description = "Dati di login non validi"),
        @ApiResponse(responseCode = "401", description = "Credenziali errate")
    })
    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@Valid @RequestBody LoginRequest request) {
        return ResponseEntity.ok(authService.login(request));
    }

    /**
     * Rinnova l'access token usando un refresh token valido.
     *
     * @param request il refresh token
     * @return il nuovo access token
     */
    @Operation(summary = "Rinnova l'access token tramite refresh token")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Token rinnovato"),
        @ApiResponse(responseCode = "400", description = "Formato request non valido"),
        @ApiResponse(responseCode = "401", description = "Refresh token scaduto o inesistente")
    })
    @PostMapping("/refresh")
    public ResponseEntity<LoginResponse> refresh(@Valid @RequestBody RefreshTokenRequest request) {
        return ResponseEntity.ok(authService.refresh(request));
    }

    /**
     * Revoca il refresh token dell'utente corrente (logout).
     *
     * @param request il refresh token da revocare
     * @return 200 OK
     */
    @Operation(summary = "Revoca il refresh token e disconnette l'utente")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Logout effettuato"),
        @ApiResponse(responseCode = "400", description = "Formato request non valido"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido")
    })
    @PostMapping("/logout")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Void> logout(@Valid @RequestBody RefreshTokenRequest request) {
        authService.logout(request);
        return ResponseEntity.ok().build();
    }

    /**
     * Cambio password obbligatorio al primo accesso.
     * Non richiede la password attuale.
     *
     * @param request nuova password e conferma
     * @return 200 OK
     */
    @Operation(summary = "Cambio password obbligatorio al primo accesso")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Password aggiornata"),
        @ApiResponse(responseCode = "400", description = "Password non conforme alle regole o mismatch conferma"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido")
    })
    @PostMapping("/primo-accesso")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Void> primoAccesso(@Valid @RequestBody PrimoAccessoRequest request) {
        authService.primoAccesso(request);
        return ResponseEntity.ok().build();
    }

    /**
     * Cambio password volontario dell'utente autenticato.
     *
     * @param request password attuale, nuova e conferma
     * @return 200 OK
     */
    @Operation(summary = "Cambio password volontario dell'utente autenticato")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Password cambiata"),
        @ApiResponse(responseCode = "400", description = "Password non conforme o mismatch conferma"),
        @ApiResponse(responseCode = "401", description = "Token assente o password attuale errata")
    })
    @PostMapping("/cambia-password")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Void> cambiaPassword(@Valid @RequestBody CambioPasswordRequest request) {
        authService.cambiaPassword(request);
        return ResponseEntity.ok().build();
    }

    /**
     * Richiede il reset della password dimenticata.
     * Risponde sempre 200 per evitare username enumeration.
     *
     * @param request lo username dell'utente
     * @return sempre 200 OK
     */
    @Operation(summary = "Richiede il reset della password dimenticata")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Richiesta accettata (risposta uniforme per evitare username enumeration)"),
        @ApiResponse(responseCode = "400", description = "Formato request non valido")
    })
    @PostMapping("/password-dimenticata")
    public ResponseEntity<Void> passwordDimenticata(@Valid @RequestBody PasswordDimenticataRequest request) {
        authService.richiediReset(request);
        return ResponseEntity.ok().build();
    }
}
