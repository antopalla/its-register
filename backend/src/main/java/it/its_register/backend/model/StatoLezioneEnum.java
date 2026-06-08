package it.its_register.backend.model;

/**
 * Stati possibili di una lezione nel suo ciclo di vita.
 * Persistito come stringa su DB — mai usare ORDINAL.
 *
 * @see it.its_register.backend.pattern.state.StatoLezione
 */
public enum StatoLezioneEnum {
    /** Lezione pianificata, non ancora iniziata. Modificabile. */
    PIANIFICATA,
    /** Lezione avviata dal tutor, in svolgimento. Registrazione assenze attiva. */
    IN_CORSO,
    /** Lezione conclusa e firmata. Sola lettura assoluta. */
    COMPLETATA
}
