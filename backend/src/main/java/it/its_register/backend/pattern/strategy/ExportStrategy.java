package it.its_register.backend.pattern.strategy;

import it.its_register.backend.dto.ExportConfig;

/**
 * Contratto del pattern Strategy per la serializzazione dei dati di export.
 * <p>
 * Ogni implementazione produce un formato di file diverso (XLSX presenze,
 * XLSX riepilogo docenti, XLSX calendario) a partire dagli stessi dati aggregati.
 * Aggiungere un nuovo formato significa creare una nuova Strategy senza toccare
 * nulla del layer Command o Service (principio Open/Closed).
 * </p>
 *
 * @param <T> il tipo dell'oggetto dati aggregati da serializzare
 * @see it.its_register.backend.pattern.command.ExportCommand
 */
public interface ExportStrategy<T> {

    /**
     * Serializza i dati aggregati nel formato specifico della Strategy.
     *
     * @param data   i dati aggregati calcolati dal service
     * @param config la configurazione dell'export (istituto, edizione, periodo, locale)
     * @return i byte del file prodotto
     * @throws Exception in caso di errore di serializzazione
     */
    byte[] serialize(T data, ExportConfig config);
}
