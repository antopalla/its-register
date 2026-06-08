package it.its_register.backend.model;

/**
 * Stato di un documento caricato nel sistema (materiali lezione, allegati modulo).
 * Permette di distinguere i file ancora in upload da quelli pronti al download.
 */
public enum StatoDocumento {
    /** Upload in corso — il file non è ancora disponibile per il download. */
    UPLOADING,
    /** File scritto e rinominato atomicamente — disponibile al download. */
    DISPONIBILE,
    /** Upload fallito a causa di un errore I/O — il record è persistito ma il file non esiste. */
    ERRORE
}
