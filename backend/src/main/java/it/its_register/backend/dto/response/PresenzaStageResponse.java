package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * Risposta con i dati di una presenza stage.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PresenzaStageResponse {

    private Long id;
    private LocalDate data;
    private boolean presente;
    private LocalTime orarioIngresso;
    private LocalTime orarioUscita;
    private boolean firmata;
    private String note;
    private Long stageId;
}
