package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * Risposta con i dati di uno stage.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StageResponse {

    private Long id;
    private LocalDate dataInizio;
    private LocalDate dataFine;
    private Integer oreTotali;
    private String stato;

    private Long studenteId;
    private String studenteNome;
    private String studenteCognome;

    private Long aziendaId;
    private String aziendaNome;

    private Long tutorAziendaleId;
    private String tutorAziendaleNome;

    private Integer oreEffettuate;
}
