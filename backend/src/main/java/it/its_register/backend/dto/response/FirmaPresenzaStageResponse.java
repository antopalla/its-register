package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * Risposta normalizzata per la firma giornaliera di presenza stage.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FirmaPresenzaStageResponse {

    private Long id;
    private Long stageId;
    private LocalDate data;
    private boolean firmata;
    private boolean presente;
    private LocalTime orarioIngresso;
    private LocalTime orarioUscita;
    private String note;
}
