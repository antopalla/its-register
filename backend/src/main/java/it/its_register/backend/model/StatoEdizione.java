package it.its_register.backend.model;

/**
 * Stato del ciclo di vita di un'edizione del corso.
 */
public enum StatoEdizione {
    /** Edizione in corso con studenti attivi. */
    ATTIVA,
    /** Edizione terminata, non più modificabile. */
    CONCLUSA,
    /** Edizione archiviata — visibile solo per consultazione storica. */
    ARCHIVIATA
}
