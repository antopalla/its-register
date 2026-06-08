package it.its_register.backend.service.impl;

import it.its_register.backend.service.definition.PasswordGeneratorService;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;

/**
 * Implementazione di {@link PasswordGeneratorService} basata su SecureRandom.
 */
@Service
public class PasswordGeneratorServiceImpl implements PasswordGeneratorService {

    private static final String MAIUSCOLE  = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    private static final String MINUSCOLE  = "abcdefghijklmnopqrstuvwxyz";
    private static final String CIFRE      = "0123456789";
    private static final String SPECIALI   = "!@#$%&*?";
    private static final String TUTTI      = MAIUSCOLE + MINUSCOLE + CIFRE + SPECIALI;

    private static final int LUNGHEZZA = 12;
    private final SecureRandom random = new SecureRandom();

    /**
     * {@inheritDoc}
     */
    @Override
    public String genera() {
        char[] password = new char[LUNGHEZZA];

        // Garantisce almeno uno di ogni categoria
        password[0] = carattereCasuale(MAIUSCOLE);
        password[1] = carattereCasuale(MINUSCOLE);
        password[2] = carattereCasuale(CIFRE);
        password[3] = carattereCasuale(SPECIALI);

        // Riempie i restanti con caratteri casuali dal set completo
        for (int i = 4; i < LUNGHEZZA; i++) {
            password[i] = carattereCasuale(TUTTI);
        }

        // Mescola per non avere sempre le categorie nelle stesse posizioni
        for (int i = LUNGHEZZA - 1; i > 0; i--) {
            int j = random.nextInt(i + 1);
            char tmp = password[i];
            password[i] = password[j];
            password[j] = tmp;
        }

        return new String(password);
    }

    private char carattereCasuale(String set) {
        return set.charAt(random.nextInt(set.length()));
    }
}
