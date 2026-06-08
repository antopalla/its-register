package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta del gate di valutazione per un modulo/edizione.
 * Indica se il docente può aprire la scheda valutazione studente.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class GateValutazioneResponse {

    /**
     * true se tutte le lezioni del modulo per l'edizione sono COMPLETATA
     * e le ore accumulate raggiungono le ore richieste.
     */
    private boolean sbloccata;

    /**
     * Ore completate (somma delle durate delle lezioni COMPLETATA in ore intere).
     */
    private int oreCompletate;

    /**
     * Ore totali richieste dal modulo (modulo.oreTotali).
     */
    private int oreRichieste;
}
