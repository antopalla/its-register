package it.its_register.backend.dto.request;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import com.fasterxml.jackson.annotation.JsonProperty;

/**
 * DTO per la creazione o modifica di un'azienda ospitante.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AziendaRequest {

    @NotBlank(message = "La ragione sociale è obbligatoria")
    private String ragioneSociale;

    @NotBlank(message = "La partita IVA è obbligatoria")
    @Pattern(regexp = "^\\d{11}$", message = "La partita IVA deve essere composta da 11 cifre numeriche")
    @JsonProperty("piva")
    private String pIva;

    private String sedeLegale;
    private String referente;
    private String telefono;

    @Email(message = "Formato email non valido")
    private String email;
}
