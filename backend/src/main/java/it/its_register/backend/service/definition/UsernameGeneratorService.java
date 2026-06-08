package it.its_register.backend.service.definition;

/**
 * Servizio per la generazione di username univoci nel formato nome.cognome.
 */
public interface UsernameGeneratorService {

    /**
     * Genera uno username univoco nel formato {@code nome.cognome}.
     * In caso di omonimi aggiunge un progressivo numerico: antonio.palladino,
     * antonio1.palladino, antonio2.palladino, ecc.
     * Gli accenti vengono normalizzati (Normalizer.NFD) e i caratteri non-ASCII rimossi.
     *
     * @param nome    il nome dell'utente
     * @param cognome il cognome dell'utente
     * @return lo username univoco generato
     */
    String genera(String nome, String cognome);
}
