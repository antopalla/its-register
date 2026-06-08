package it.its_register.backend.service;

import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.model.Utente;
import it.its_register.backend.service.impl.CredenzialiServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

class CredenzialiServiceImplTest {

    @TempDir
    Path tempDir;

    private CredenzialiServiceImpl buildService() throws Exception {
        return new CredenzialiServiceImpl(tempDir.toString(), 24L);
    }

    @Test
    @DisplayName("generaFileSingolo | crea file .txt con contenuto corretto")
    void testGeneraFileSingolo_CreaFile_ComportamentoAtteso() throws Exception {
        // setup
        CredenzialiServiceImpl service = buildService();
        Utente utente = new Utente();
        utente.setId(1L);
        utente.setNome("Mario");
        utente.setCognome("Rossi");
        utente.setUsername("mario.rossi");

        // call
        CredenzialDownloadResponse response = service.generaFileSingolo(utente, "TempPass1!");

        // assert
        assertNotNull(response);
        assertTrue(response.getDownloadUrl().contains("1"));
        assertTrue(response.getScadenzaOre() > 0);

        // Verifica che il file esista — nome: {id}_credenziali.txt
        Path file = tempDir.resolve("1_credenziali.txt");
        assertTrue(Files.exists(file), "File credenziali deve esistere come 1_credenziali.txt");
        String content = Files.readString(file);
        assertTrue(content.contains("Mario Rossi"));
        assertTrue(content.contains("mario.rossi"));
        assertTrue(content.contains("TempPass1!"));
    }

    @Test
    @DisplayName("pulisciScaduti | non elimina file recenti")
    void testPulisciScaduti_FileRecenti_ComportamentoAtteso() throws Exception {
        // setup — crea un file "nuovo"
        CredenzialiServiceImpl service = buildService();
        Path file = tempDir.resolve("test.txt");
        Files.writeString(file, "test");

        // call
        int eliminati = service.pulisciScaduti();

        // assert — file recente non eliminato
        assertEquals(0, eliminati);
        assertTrue(Files.exists(file));
    }

    @Test
    @DisplayName("generaZipMassivo | crea file .zip con sottocartelle per ruolo")
    void testGeneraZipMassivo_CreaZip_ComportamentoAtteso() throws Exception {
        // setup
        CredenzialiServiceImpl service = buildService();
        Utente studente = new Utente();
        studente.setId(1L); studente.setNome("S"); studente.setCognome("T");
        studente.setUsername("s.t");

        Map<String, java.util.List<Map.Entry<Utente, String>>> mappa = Map.of(
                "STUDENTE", java.util.List.of(Map.entry(studente, "Pass1!"))
        );

        // call
        String zipPath = service.generaZipMassivo(mappa, "job-uuid-001");

        // assert
        assertNotNull(zipPath);
        assertTrue(Files.exists(Path.of(zipPath)));
        assertTrue(zipPath.endsWith(".zip"));
    }
}
