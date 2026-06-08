package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * DTO per la firma di una presenza stage da parte del tutor aziendale.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PresenzaStageRequest {

    @NotNull(message = "La data è obbligatoria")
    private LocalDate data;

    @NotNull(message = "Il flag presente è obbligatorio")
    private Boolean presente;

    private LocalTime orarioIngresso;

    private LocalTime orarioUscita;

    private String note;
}
