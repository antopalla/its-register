package it.its_register.backend.dto.request;

import jakarta.validation.constraints.AssertTrue;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * DTO per la modifica di un stage: date, ore totali, tutor aziendale.
 * Non permette il cambio di studente o azienda — quei campi sono immutabili
 * dopo la creazione dello stage.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AggiornaStageRequest {

    /** Data di inizio dello stage (obbligatoria). */
    @NotNull(message = "La data di inizio è obbligatoria")
    private LocalDate dataInizio;

    /** Data di fine dello stage (opzionale, deve essere successiva a dataInizio se presente). */
    private LocalDate dataFine;

    /** Ore totali previste per lo stage (deve essere positivo se presente). */
    @Positive
    private Integer oreTotali;

    /** ID del tutor aziendale da assegnare allo stage (nullable = nessun tutor). */
    private Long tutorAziendaleId;

    /**
     * Validazione cross-field: la data di fine deve essere successiva alla data di inizio.
     *
     * @return {@code true} se la coppia di date è valida o se una delle due è assente
     */
    @AssertTrue(message = "La data di fine deve essere successiva alla data di inizio")
    public boolean isDateValide() {
        if (dataInizio == null || dataFine == null) return true;
        return dataFine.isAfter(dataInizio);
    }
}
