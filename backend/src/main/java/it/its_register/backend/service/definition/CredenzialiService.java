package it.its_register.backend.service.definition;

import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.model.Utente;

import java.util.List;
import java.util.Map;

/**
 * Servizio per la generazione e la pulizia dei file credenziali.
 */
public interface CredenzialiService {

    /**
     * Genera il file .txt con le credenziali di un singolo utente e
     * restituisce l'URL per il download (disponibile 24 ore).
     *
     * @param utente   l'utente per cui generare il file
     * @param password la password in chiaro (viene subito scartata dopo la scrittura)
     * @return il DTO con il downloadUrl
     * @throws Exception se la scrittura del file fallisce
     */
    CredenzialDownloadResponse generaFileSingolo(Utente utente, String password);

    /**
     * Genera lo ZIP con i file credenziali per l'import massivo,
     * organizzati in sottocartelle per ruolo (/studenti/, /docenti/, ecc.).
     *
     * @param credenzialiPerRuolo mappa ruolo → lista coppie (Utente, passwordInChiaro)
     * @param jobId               identificativo dell'import per nominare il file
     * @return il percorso del file .zip generato
     * @throws Exception se la generazione dello ZIP fallisce
     */
    String generaZipMassivo(Map<String, List<Map.Entry<Utente, String>>> credenzialiPerRuolo,
                            String jobId);

    /**
     * Elimina i file credenziali scaduti (creati da più di 24 ore).
     * Invocato dallo scheduler PuliziaCredenzialiScheduler ogni notte.
     *
     * @return il numero di file eliminati
     */
    int pulisciScaduti();
}
