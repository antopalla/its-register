package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Riepilogo aggregato dell'intera classe per un modulo/edizione.
 * Usato nella riga di sommario della scheda valutazione aula.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RiepilogoAula {

    /**
     * Media aritmetica dei voti FINALE tra gli studenti con voto
     * (null se nessuno ha il voto FINALE).
     */
    private Double mediaVotoFinale;

    /**
     * Media della percentuale presenze tra tutti gli studenti iscritti ATTIVA.
     */
    private Double mediaPresenze;
}
