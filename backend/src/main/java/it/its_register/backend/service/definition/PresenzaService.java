package it.its_register.backend.service.definition;

import it.its_register.backend.pattern.strategy.PresenzeCorsoData;
import it.its_register.backend.pattern.strategy.PresenzeMensiliData;
import it.its_register.backend.pattern.strategy.RiepilogoDocentiData;

/**
 * Servizio per l'aggregazione dei dati di presenza, usato dai Command di export.
 * L'implementazione completa è in {@link it.its_register.backend.service.impl.PresenzaServiceImpl}.
 */
public interface PresenzaService {

    /**
     * Aggrega i dati di presenze mensili per l'export CONTROLLO_PRESENZE.
     *
     * @param edizioneId id dell'edizione
     * @param mese       mese di riferimento (1-12)
     * @param anno       anno di riferimento
     * @return dati aggregati pronti per la Strategy
     */
    PresenzeMensiliData aggregaPerMese(Long edizioneId, int mese, int anno);

    /**
     * Aggrega i dati di presenze per tutti i mesi dell'edizione (export multi-foglio CONTROLLO_PRESENZE).
     * <p>
     * Restituisce un {@link PresenzeCorsoData} con un {@link PresenzeCorsoData.MeseData} per ogni
     * mese in cui l'edizione ha almeno una lezione in stato {@code COMPLETATA}, ordinati per mese
     * crescente. Se non esistono lezioni completate la lista {@code mesi} è vuota.
     * </p>
     *
     * @param edizioneId id dell'edizione
     * @return dati aggregati multi-mese pronti per la Strategy
     */
    PresenzeCorsoData aggregaCurso(Long edizioneId);

    /**
     * Aggrega le ore svolte per docente per l'export RIEPILOGO_Ore_Svolte_Docenti.
     *
     * @param edizioneId id dell'edizione
     * @param anno       anno di riferimento
     * @return dati aggregati pronti per la Strategy
     */
    RiepilogoDocentiData aggregaDocenti(Long edizioneId, int anno);

    /**
     * Calcola la percentuale di presenze di uno studente per un modulo.
     * Usata da {@link it.its_register.backend.pattern.template.ValutazioneAulaGenerator}.
     *
     * @param studenteId id dello studente
     * @param moduloId   id del modulo
     * @return percentuale presenze (0.0 - 100.0)
     */
    double calcolaPercentualePresenze(Long studenteId, Long moduloId);
}
