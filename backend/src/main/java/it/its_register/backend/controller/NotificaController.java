package it.its_register.backend.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import it.its_register.backend.dto.response.NotificaResponse;
import it.its_register.backend.service.definition.NotificaService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Controller per la lettura e la gestione delle notifiche in-app.
 * Le notifiche vengono create automaticamente dagli eventi Spring
 * e dagli scheduler; questo controller espone solo la lettura e il mark-as-read.
 */
@Tag(name = "Notifiche", description = "Consultazione e gestione notifiche utente")
@RestController
@RequestMapping("/api/notifiche")
@RequiredArgsConstructor
public class NotificaController {

    private final NotificaService notificaService;

    /**
     * Restituisce le notifiche dell'utente autenticato, dalla più recente, paginate.
     * Usato come fallback offline quando il client non riceve il push WebSocket.
     *
     * @param pageable parametri di paginazione (default: size=20, sort=dataCreazione DESC)
     * @return pagina di notifiche personali
     */
    @Operation(summary = "Restituisce le notifiche dell'utente autenticato, paginate")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Pagina di notifiche"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido")
    })
    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Page<NotificaResponse>> ottieni(
            @PageableDefault(size = 20, sort = "dataCreazione", direction = Sort.Direction.DESC)
            Pageable pageable) {
        return ResponseEntity.ok(notificaService.ottieniMie(pageable));
    }

    /**
     * Segna una notifica come letta.
     *
     * @param id l'ID della notifica
     * @return la notifica aggiornata
     */
    @Operation(summary = "Segna una notifica come letta")
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Notifica segnata come letta"),
        @ApiResponse(responseCode = "401", description = "Token assente o non valido"),
        @ApiResponse(responseCode = "404", description = "Notifica non trovata")
    })
    @PatchMapping("/{id}/letta")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<NotificaResponse> segnaLetta(@PathVariable Long id) {
        return ResponseEntity.ok(notificaService.segnaLetta(id));
    }
}

