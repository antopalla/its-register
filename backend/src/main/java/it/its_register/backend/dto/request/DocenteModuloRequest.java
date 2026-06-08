package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per l'assegnazione di un docente a un modulo in un'edizione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DocenteModuloRequest {

    @NotNull(message = "Il docente è obbligatorio")
    @Positive
    private Long docenteId;

    @NotNull(message = "Il modulo è obbligatorio")
    @Positive
    private Long moduloId;

    @NotNull(message = "Le ore assegnate sono obbligatorie")
    @Positive
    private Integer oreAssegnate;
}
