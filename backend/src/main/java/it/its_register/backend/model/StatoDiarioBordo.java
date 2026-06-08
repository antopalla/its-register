package it.its_register.backend.model;

/**
 * Stato di una voce del diario di bordo compilata dallo studente durante lo stage.
 */
public enum StatoDiarioBordo {
    /** Bozza salvata ma non ancora inviata al tutor aziendale. */
    BOZZA,
    /** Inviata al tutor aziendale in attesa di validazione. */
    INVIATO,
    /** Validata dal tutor aziendale, con eventuali osservazioni. */
    VALIDATO
}
