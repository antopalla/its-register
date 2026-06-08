package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * Risposta con i dati di un voto.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VotoResponse {

    private Long id;
    private Double valore;
    private String tipo;
    private LocalDate data;
    private String note;

    private Long studenteId;
    private String studenteNome;
    private String studenteCognome;

    private Long moduloId;
    private String moduloNome;
}
