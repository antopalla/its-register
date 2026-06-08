package it.its_register.backend.service;

import it.its_register.backend.service.impl.UsernameGeneratorServiceImpl;
import it.its_register.backend.repository.UtenteRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class UsernameGeneratorServiceImplTest {

    @Mock private UtenteRepository utenteRepository;

    @InjectMocks
    private UsernameGeneratorServiceImpl service;

    @BeforeEach
    void setUp() {
        // Default: nessun omonimo
        when(utenteRepository.countByUsernameLike(anyString())).thenReturn(0L);
    }

    @Test
    @DisplayName("genera | nome.cognome semplice senza omonimi")
    void testGenera_SenzaOmonimi_ComportamentoAtteso() {
        // call
        String username = service.genera("Mario", "Rossi");

        // assert
        assertEquals("mario.rossi", username);
    }

    @Test
    @DisplayName("genera | accenti normalizzati correttamente (NFD)")
    void testGenera_AccentiNormalizzati_ComportamentoAtteso() {
        // call
        String username = service.genera("José", "André");

        // assert
        assertEquals("jose.andre", username);
    }

    @Test
    @DisplayName("genera | caratteri speciali rimossi")
    void testGenera_CaratteriSpeciali_ComportamentoAtteso() {
        // call
        String username = service.genera("Maria'Elena", "D'Amato");

        // assert
        assertEquals("mariaelena.damato", username);
    }

    @Test
    @DisplayName("genera | primo omonimo aggiunge progressivo 1")
    void testGenera_PrimoOmonimo_ComportamentoAtteso() {
        // setup — esiste già mario.rossi
        when(utenteRepository.countByUsernameLike("mario%.rossi")).thenReturn(1L);

        // call
        String username = service.genera("Mario", "Rossi");

        // assert
        assertEquals("mario1.rossi", username);
    }

    @Test
    @DisplayName("genera | secondo omonimo aggiunge progressivo 2")
    void testGenera_SecondoOmonimo_ComportamentoAtteso() {
        // setup — esistono già mario.rossi e mario1.rossi
        when(utenteRepository.countByUsernameLike("mario%.rossi")).thenReturn(2L);

        // call
        String username = service.genera("Mario", "Rossi");

        // assert
        assertEquals("mario2.rossi", username);
    }

    @Test
    @DisplayName("genera | nome vuoto non causa NullPointerException")
    void testGenera_NomeVuoto_ListaVuotaRestituita() {
        // call + assert — non deve lanciare eccezione
        assertDoesNotThrow(() -> service.genera("", "Rossi"));
    }
}
