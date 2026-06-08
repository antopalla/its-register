package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.AssertTrue;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * DTO per la creazione di uno stage.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StageRequest {

    @NotNull(message = "Lo studente è obbligatorio")
    @Positive
    private Long studenteId;

    @NotNull(message = "L'azienda è obbligatoria")
    @Positive
    private Long aziendaId;

    private Long tutorAziendaleId;

    @NotNull(message = "La data di inizio è obbligatoria")
    private LocalDate dataInizio;

    private LocalDate dataFine;

    @Positive
    private Integer oreTotali;

    @AssertTrue(message = "La data di fine deve essere successiva alla data di inizio")
    public boolean isDateValide() {
        if (dataInizio == null || dataFine == null) return true;
        return dataFine.isAfter(dataInizio);
    }
}
