package it.its_register.backend.dto.request;

import it.its_register.backend.model.StatoEdizione;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per la creazione o modifica di un'edizione del corso.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EdizioneRequest {

    @NotBlank(message = "Il nome è obbligatorio")
    private String nome;

    @NotBlank(message = "L'anno accademico è obbligatorio")
    private String annoAccademico;

    @NotNull(message = "Lo stato è obbligatorio")
    private StatoEdizione stato;

    @Positive
    private Long finanziamentoId;
}
