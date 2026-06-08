package it.its_register.backend.dto.request;

import it.its_register.backend.model.Priorita;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * DTO per la pubblicazione di una circolare.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CircolareRequest {

    @NotBlank(message = "Il titolo è obbligatorio")
    private String titolo;

    @NotBlank(message = "Il corpo della circolare è obbligatorio")
    private String corpo;

    @NotNull(message = "La priorità è obbligatoria")
    private Priorita priorita;

    @NotEmpty(message = "Almeno un destinatario è obbligatorio")
    @Valid
    private List<CircolareDestinatarioRequest> destinatari;
}
