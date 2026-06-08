package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per la creazione o modifica di un modulo didattico.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ModuloRequest {

    @NotBlank(message = "Il nome è obbligatorio")
    private String nome;

    @NotNull(message = "Le ore totali sono obbligatorie")
    @Positive
    private Integer oreTotali;

    private String descrizione;

    private Boolean riutilizzabile;
}
