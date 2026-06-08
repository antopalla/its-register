package it.its_register.backend.dto.request;

import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * DTO per la creazione o modifica di una lezione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LezioneRequest {

    @NotNull(message = "Il modulo è obbligatorio")
    @Positive
    private Long moduloId;

    @NotNull(message = "L'edizione è obbligatoria")
    @Positive
    private Long edizioneId;

    @NotNull(message = "La data è obbligatoria")
    private LocalDate data;

    @NotNull(message = "L'orario di inizio è obbligatorio")
    private LocalTime orarioInizio;

    @NotNull(message = "L'orario di fine è obbligatorio")
    private LocalTime orarioFine;

    @NotBlank(message = "L'argomento è obbligatorio")
    @Size(max = 500)
    private String argomento;

    /** Esercizi assegnati — opzionale. */
    private String esercizi;

    @AssertTrue(message = "L'orario di fine deve essere successivo all'orario di inizio")
    public boolean isOrarioValido() {
        if (orarioInizio == null || orarioFine == null) return true;
        return orarioFine.isAfter(orarioInizio);
    }
}
