package it.its_register.backend.model;

/**
 * Tipo di destinatario di una circolare.
 * Determina come viene risolta la lista degli utenti da notificare.
 */
public enum TipoDestinatario {
    /** Tutti gli utenti attivi del sistema al momento della pubblicazione. */
    TUTTI,
    /** Tutti gli studenti (e i loro tutor) iscritti a una specifica edizione. */
    EDIZIONE,
    /** Tutti gli utenti che ricoprono un determinato ruolo. */
    RUOLO,
    /** Un singolo utente identificato per id. */
    UTENTE
}
