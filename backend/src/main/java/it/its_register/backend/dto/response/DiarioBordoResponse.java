package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * Risposta con i dati di una voce del diario di bordo.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DiarioBordoResponse {

    private Long id;
    private LocalDate data;
    private String attivita;
    private LocalTime orarioInizio;
    private LocalTime orarioFine;
    private String stato;
    private String osservazioni;
    private Long stageId;
}
