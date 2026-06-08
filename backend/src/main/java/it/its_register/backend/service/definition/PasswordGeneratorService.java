package it.its_register.backend.service.definition;

/**
 * Servizio per la generazione di password temporanee sicure.
 */
public interface PasswordGeneratorService {

    /**
     * Genera una password temporanea casuale di 12 caratteri con SecureRandom.
     * Garantisce almeno 1 maiuscola, 1 minuscola, 1 cifra e 1 carattere speciale.
     *
     * @return la password in chiaro (da usare una sola volta e poi scartare)
     */
    String genera();
}
