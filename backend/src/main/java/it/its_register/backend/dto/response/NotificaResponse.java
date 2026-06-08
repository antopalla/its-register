package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Risposta con i dati di una notifica in-app.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NotificaResponse {

    private Long id;
    private String tipo;
    private String titolo;
    private String corpo;
    private String priorita;
    private String linkRiferimento;
    private boolean letto;
    private LocalDateTime dataCreazione;
}
