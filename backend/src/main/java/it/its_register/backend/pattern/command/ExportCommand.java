package it.its_register.backend.pattern.command;

/**
 * Contratto del pattern Command per gli export asincroni siciliafse1420.
 * <p>
 * Ogni implementazione incapsula una richiesta di export completa:
 * recupera i dati dal service, li passa alla Strategy corretta e
 * restituisce il file prodotto come array di byte.
 * Il Command viene accodato nella {@link ExportQueue} dal thread HTTP
 * e consumato da un worker del {@link ExportWorkerPool}.
 * </p>
 *
 * @see it.its_register.backend.pattern.strategy.ExportStrategy
 */
public interface ExportCommand {

    /**
     * Esegue l'export e restituisce i byte del file prodotto (XLSX o altro formato).
     *
     * @return i byte del file da consegnare al client
     * @throws Exception in caso di errore nel recupero dati o nella serializzazione
     */
    byte[] execute();

    /**
     * Restituisce il jobId associato a questo comando,
     * usato dall'{@link ExportWorker} per aggiornare lo stato su DB.
     *
     * @return l'UUID del job su DB
     */
    String getJobId();
}
