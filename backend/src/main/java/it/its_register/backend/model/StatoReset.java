package it.its_register.backend.model;

/**
 * Stato di una richiesta di reset password inviata da un utente alla segreteria.
 */
public enum StatoReset {
    /** Richiesta ricevuta, in attesa che la segreteria la elabori. */
    APERTA,
    /** La segreteria ha generato le nuove credenziali e le ha consegnato all'utente. */
    COMPLETATA
}
