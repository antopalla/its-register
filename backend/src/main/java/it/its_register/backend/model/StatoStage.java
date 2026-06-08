package it.its_register.backend.model;

/**
 * Stato di un periodo di stage presso un'azienda ospitante.
 */
public enum StatoStage {
    /** Stage in corso. */
    ATTIVO,
    /** Stage concluso regolarmente. */
    COMPLETATO,
    /** Stage interrotto prima del termine previsto. */
    INTERROTTO
}
