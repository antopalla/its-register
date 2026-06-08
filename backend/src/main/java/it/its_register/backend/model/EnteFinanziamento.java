package it.its_register.backend.model;

/**
 * Ente finanziatore di un'edizione del corso ITS.
 */
public enum EnteFinanziamento {
    /** Piano Nazionale di Ripresa e Resilienza. */
    PNRR,
    /** Fondo Sociale Europeo 2014-2020. */
    FSE,
    /** Finanziamento regionale (es. Regione Siciliana). */
    REGIONE,
    /** Altro tipo di finanziamento non classificato. */
    ALTRO
}
