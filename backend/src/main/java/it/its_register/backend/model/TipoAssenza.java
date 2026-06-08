package it.its_register.backend.model;

/**
 * Tipo di assenza registrata per uno studente durante una lezione.
 * I valori sono allineati alla nomenclatura del formato siciliafse1420.
 */
public enum TipoAssenza {
    /** Assenza per l'intera durata della lezione. */
    ASSENZA,
    /** Arrivo in ritardo rispetto all'orario di inizio. */
    RITARDO,
    /** Uscita anticipata rispetto all'orario di fine. */
    USCITA_ANT
}
