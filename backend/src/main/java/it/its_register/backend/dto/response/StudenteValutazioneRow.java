package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Riga di valutazione di uno studente nella scheda valutazione aula.
 * Contiene i voti inseriti dal docente e la percentuale di presenze.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class StudenteValutazioneRow {

    private Long studenteId;
    private String nome;
    private String cognome;
    private Double votoInItinere;
    private Double votoFinale;
    private Double percentualePresenze;

}
