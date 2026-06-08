package it.its_register.backend.service;

import it.its_register.backend.service.impl.PasswordGeneratorServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.RepeatedTest;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PasswordGeneratorServiceImplTest {

    private final PasswordGeneratorServiceImpl service = new PasswordGeneratorServiceImpl();

    @Test
    @DisplayName("genera | password di esattamente 12 caratteri")
    void testGenera_Lunghezza_ComportamentoAtteso() {
        String pwd = service.genera();
        assertEquals(12, pwd.length());
    }

    @RepeatedTest(10)
    @DisplayName("genera | contiene almeno una maiuscola, minuscola, cifra e speciale")
    void testGenera_ComplessitaMinima_ComportamentoAtteso() {
        String pwd = service.genera();
        assertTrue(pwd.chars().anyMatch(Character::isUpperCase),  "Manca maiuscola");
        assertTrue(pwd.chars().anyMatch(Character::isLowerCase),  "Manca minuscola");
        assertTrue(pwd.chars().anyMatch(Character::isDigit),      "Manca cifra");
        assertTrue(pwd.chars().anyMatch(c -> "!@#$%&*?".indexOf(c) >= 0), "Manca speciale");
    }

    @Test
    @DisplayName("genera | due password consecutive sono diverse")
    void testGenera_Casualita_ComportamentoAtteso() {
        // Con alta probabilità due password diverse — verifica la casualità
        long diversi = 0;
        for (int i = 0; i < 20; i++) {
            if (!service.genera().equals(service.genera())) diversi++;
        }
        assertTrue(diversi >= 15, "Le password dovrebbero essere prevalentemente diverse");
    }
}
