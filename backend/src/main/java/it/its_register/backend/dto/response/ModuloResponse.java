package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta con i dati di un modulo didattico.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ModuloResponse {

    private Long id;
    private String nome;
    private Integer oreTotali;
    private String descrizione;
    private boolean riutilizzabile;
}
