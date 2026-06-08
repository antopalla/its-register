package it.its_register.backend.model;

/**
 * Tipo di job eseguito dagli scheduler periodici.
 * Usato da {@link JobLog} per tenere traccia delle esecuzioni giornaliere
 * ed evitare invii duplicati in caso di restart o ambienti multi-istanza.
 */
public enum TipoJobLog {
    /** Job che notifica gli studenti senza voce diario per il giorno corrente. */
    DIARIO_DA_COMPILARE,
    /** Job che ricalcola le soglie assenze per tutti gli studenti attivi. */
    SOGLIA_ASSENZE_SUPERATA,
    /** Job che elimina i file credenziali (.txt/.zip) scaduti (> 24h). */
    PULIZIA_CREDENZIALI
}
