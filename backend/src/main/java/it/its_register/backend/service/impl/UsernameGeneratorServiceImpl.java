package it.its_register.backend.service.impl;

import it.its_register.backend.repository.UtenteRepository;
import it.its_register.backend.service.definition.UsernameGeneratorService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.text.Normalizer;

/**
 * Implementazione di {@link UsernameGeneratorService} per la generazione di username univoci nel formato nome.cognome.
 */
@Service
@RequiredArgsConstructor
public class UsernameGeneratorServiceImpl implements UsernameGeneratorService {

    private final UtenteRepository utenteRepository;

    /**
     * {@inheritDoc}
     */
    @Override
    public String genera(String nome, String cognome) {
        String nomeNorm    = normalizza(nome);
        String cognomeNorm = normalizza(cognome);
        String base        = nomeNorm + "." + cognomeNorm;

        // Conta quanti username seguono il pattern "nome%.cognome" nel DB
        // per gestire gli omonimi con progressivo numerico
        long contatore = utenteRepository.countByUsernameLike(nomeNorm + "%" + "." + cognomeNorm);

        return contatore == 0 ? base : nomeNorm + contatore + "." + cognomeNorm;
    }

    /**
     * Normalizza una stringa: decompone i caratteri accentati (NFD),
     * rimuove i diacritici e i caratteri non-ASCII, e converte in minuscolo.
     * "José" --> "jose", "André" --> "andre"
     */
    private String normalizza(String input) {
        if (input == null) return "";
        return Normalizer.normalize(input, Normalizer.Form.NFD)
                .replaceAll("[\\p{InCombiningDiacriticalMarks}]", "")
                .replaceAll("[^a-zA-Z0-9]", "")
                .toLowerCase();
    }
}
