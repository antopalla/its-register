package it.its_register.backend.dto.request;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Request per l'aggiornamento delle ore assegnate a un docente-modulo.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AggiornaMontOreRequest {

    @NotNull(message = "Le ore assegnate sono obbligatorie")
    @Min(value = 1, message = "Le ore assegnate devono essere almeno 1")
    @Max(value = 999, message = "Le ore assegnate non possono superare 999")
    private Integer oreAssegnate;
}
