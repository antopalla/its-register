package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import com.fasterxml.jackson.annotation.JsonProperty;

/**
 * Risposta con i dati di un'azienda ospitante.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AziendaResponse {

    private Long id;
    private String ragioneSociale;
    @JsonProperty("piva")
    private String pIva;
    private String sedeLegale;
    private String referente;
    private String telefono;
    private String email;
}
