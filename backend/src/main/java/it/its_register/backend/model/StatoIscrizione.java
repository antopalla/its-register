package it.its_register.backend.model;

/**
 * Stato dell'iscrizione di uno studente a un'edizione del corso.
 * Permette di tracciare l'intera storicità — ritiri, trasferimenti e completamenti.
 */
public enum StatoIscrizione {
    /** Iscrizione corrente e attiva. */
    ATTIVA,
    /** Lo studente si è ritirato dal corso. */
    RITIRATO,
    /** Lo studente è stato trasferito a un'altra edizione. */
    TRASFERITO,
    /** Lo studente ha completato il percorso formativo. */
    COMPLETATO
}
