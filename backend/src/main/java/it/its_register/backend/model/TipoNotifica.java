package it.its_register.backend.model;

/**
 * Tipo di notifica in-app, usato dal frontend per scegliere icona e testo da mostrare.
 */
public enum TipoNotifica {
    /** Una nuova circolare è stata pubblicata e indirizzata all'utente. */
    NUOVA_CIRCOLARE,
    /** Il docente ha inserito un voto per lo studente. */
    VOTO_PUBBLICATO,
    /** Il tutor aziendale ha validato una voce del diario di bordo. */
    DIARIO_VALIDATO,
    /** Il tutor ha registrato un'assenza per lo studente. */
    ASSENZA_REGISTRATA,
    /** Le ore di assenza dello studente hanno superato la soglia configurata. */
    SOGLIA_ASSENZE_SUPERATA,
    /** Una lezione inizierà entro un'ora. */
    LEZIONE_IMMINENTE,
    /** Lo studente non ha ancora compilato il diario di bordo per oggi. */
    DIARIO_DA_COMPILARE,
    /** Un utente ha richiesto il reset della propria password. */
    RESET_PASSWORD_RICHIESTO,
    /** È arrivato un nuovo messaggio in una conversazione. */
    NUOVO_MESSAGGIO
}
