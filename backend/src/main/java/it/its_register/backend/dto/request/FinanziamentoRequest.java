package it.its_register.backend.dto.request;

import it.its_register.backend.model.EnteFinanziamento;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

/**
 * DTO per la creazione o modifica di un finanziamento.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FinanziamentoRequest {

    @NotBlank(message = "Il codice bando è obbligatorio")
    private String codiceBando;

    @NotNull(message = "L'anno è obbligatorio")
    @Positive
    private Integer anno;

    private BigDecimal importo;

    @NotNull(message = "L'ente finanziatore è obbligatorio")
    private EnteFinanziamento ente;

    private String descrizione;
}
