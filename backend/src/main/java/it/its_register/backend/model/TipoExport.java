package it.its_register.backend.model;

/**
 * Tipo di export asincrono richiesto dall'amministratore.
 * Ogni tipo corrisponde a una Strategy XLSX dedicata (siciliafse1420).
 */
public enum TipoExport {
    /** Registro presenze mensile — formato CONTROLLO_PRESENZE. */
    PRESENZE_MENSILI,
    /** Ore svolte per docente e modulo — formato RIEPILOGO_Ore_Svolte_Docenti. */
    RIEPILOGO_DOCENTI,
    /** Calendario lezioni per import su piattaforma regionale. */
    CALENDARIO
}
