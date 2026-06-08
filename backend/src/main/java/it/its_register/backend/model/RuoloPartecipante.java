package it.its_register.backend.model;

/**
 * Ruolo di un utente all'interno di una conversazione di gruppo.
 */
public enum RuoloPartecipante {
    /** Partecipante normale, può leggere e scrivere messaggi. */
    MEMBRO,
    /** Amministratore del gruppo, può aggiungere e rimuovere partecipanti. */
    ADMIN_GRUPPO
}
