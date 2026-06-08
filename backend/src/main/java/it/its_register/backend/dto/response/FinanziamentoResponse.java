package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

/**
 * Risposta con i dati di un finanziamento.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FinanziamentoResponse {

    private Long id;
    private String codiceBando;
    private Integer anno;
    private BigDecimal importo;
    private String ente;
    private String descrizione;
}
