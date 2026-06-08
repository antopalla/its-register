package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * DTO per l'inserimento di una voce nel diario di bordo da parte dello studente.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DiarioBordoRequest {

    @NotNull(message = "La data è obbligatoria")
    private LocalDate data;

    @NotBlank(message = "La descrizione delle attività è obbligatoria")
    private String attivita;

    private LocalTime orarioInizio;
    private LocalTime orarioFine;
}
