package it.its_register.backend.model;

/**
 * Ruoli degli utenti del sistema ITS Register.
 * <p>
 * Usato come valore discriminatore nella gerarchia SINGLE_TABLE di {@link Utente},
 * come valore per i destinatari di tipo RUOLO nelle circolari, e come base
 * per le authority Spring Security (prefix "ROLE_" + nome enum).
 * </p>
 */
public enum Ruolo {
    /** Segreteria — accesso totale a tutte le funzionalità. */
    ADMIN,
    /** Tutor interno — gestione presenze, calendario, circolari, voti. */
    TUTOR,
    /** Tutor aziendale — gestione studenti in stage assegnati. */
    TUTOR_AZ,
    /** Docente — gestione lezioni dei propri moduli e valutazioni. */
    DOCENTE,
    /** Studente — accesso in sola lettura, scrittura diario di bordo (anno 2). */
    STUDENTE
}
