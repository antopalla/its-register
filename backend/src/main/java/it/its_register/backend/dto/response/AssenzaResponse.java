package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalTime;

/**
 * Risposta con i dati di un'assenza.
 * Le ore assenza sono calcolate a runtime (mai persistite su DB).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AssenzaResponse {

    private Long id;
    private String tipo;
    private LocalTime orarioInizio;
    private LocalTime orarioFine;
    private String note;

    /** Calcolata a runtime: (orarioFine - orarioInizio) in ore. */
    private Double oreAssenza;

    // Studente flat
    private Long studenteId;
    private String studenteNome;
    private String studenteCognome;
}
