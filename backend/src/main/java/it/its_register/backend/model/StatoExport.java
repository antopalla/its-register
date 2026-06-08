package it.its_register.backend.model;

/**
 * Stato di elaborazione di un job di export asincrono.
 *
 * @see it.its_register.backend.model.ExportJob
 */
public enum StatoExport {
    /** Job creato e in attesa di essere preso in carico da un worker. */
    PENDING,
    /** Un worker ha prelevato il job e sta generando il file. */
    RUNNING,
    /** File generato con successo e disponibile per il download. */
    DONE,
    /** Generazione fallita — il campo errore contiene i dettagli. */
    ERROR
}
