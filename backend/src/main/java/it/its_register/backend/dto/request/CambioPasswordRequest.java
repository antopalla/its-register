package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per il cambio password volontario da parte dell'utente autenticato.
 * Richiede la password attuale per verifica.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CambioPasswordRequest {

    @NotBlank(message = "La password attuale è obbligatoria")
    private String passwordAttuale;

    @NotBlank(message = "La nuova password è obbligatoria")
    @Size(min = 8, message = "La password deve contenere almeno 8 caratteri")
    private String nuovaPassword;

    @NotBlank(message = "La conferma password è obbligatoria")
    private String confermaPassword;
}
