package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per il cambio password obbligatorio al primo accesso.
 * Non richiede la password attuale — il flag passwordDaModificare garantisce
 * che si tratti del primo accesso (PRD §4.4).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PrimoAccessoRequest {

    @NotBlank(message = "La nuova password è obbligatoria")
    @Size(min = 8, message = "La password deve contenere almeno 8 caratteri")
    private String nuovaPassword;

    @NotBlank(message = "La conferma password è obbligatoria")
    private String confermaPassword;
}
