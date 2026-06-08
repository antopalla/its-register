package it.its_register.backend.service.impl;

import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.model.Utente;
import it.its_register.backend.service.definition.CredenzialiService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * Implementazione di {@link CredenzialiService} per la generazione e la pulizia dei file credenziali.
 */
@Slf4j
@Service
public class CredenzialiServiceImpl implements CredenzialiService {

    private final Path baseDir;
    private final long scadenzaOre;

    public CredenzialiServiceImpl(
            @Value("${storage.credentials.base-directory:./uploads/credentials}") String baseDirPath,
            @Value("${app.credenziali.expiry-hours:24}") long scadenzaOre) throws IOException {
        this.baseDir    = Paths.get(baseDirPath);
        this.scadenzaOre = scadenzaOre;
        Files.createDirectories(this.baseDir);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public CredenzialDownloadResponse generaFileSingolo(Utente utente, String password) {
        String nomeFile = utente.getId() + "_credenziali.txt";
        Path percorso   = baseDir.resolve(nomeFile);

        String contenuto = buildContenutoTxt(utente.getNome() + " " + utente.getCognome(),
                utente.getUsername(), password);

        // Scrittura atomica: .tmp poi rename per evitare letture parziali
        Path tmp = baseDir.resolve(nomeFile + ".tmp");
        try {
            Files.writeString(tmp, contenuto);
            Files.move(tmp, percorso, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
        } catch (IOException e) {
            throw new RuntimeException("Errore scrittura file credenziali per " + utente.getUsername(), e);
        }

        log.info("File credenziali generato per utente={}", utente.getUsername());

        return CredenzialDownloadResponse.builder()
                .downloadUrl("/api/users/" + utente.getId() + "/credenziali")
                .scadenzaOre((int) scadenzaOre)
                .build();
    }

    /** {@inheritDoc} */
    @Override
    public String generaZipMassivo(Map<String, List<Map.Entry<Utente, String>>> credenzialiPerRuolo,
                                    String jobId) {
        Path zipPath = baseDir.resolve("import-" + jobId + ".zip");

        try (ZipOutputStream zos = new ZipOutputStream(Files.newOutputStream(zipPath))) {
            for (Map.Entry<String, List<Map.Entry<Utente, String>>> ruoloEntry : credenzialiPerRuolo.entrySet()) {
                String cartella = ruoloEntry.getKey() + "/"; // "studenti/", "docenti/", "tutor/", "tutor_az/"

                for (Map.Entry<Utente, String> credEntry : ruoloEntry.getValue()) {
                    Utente utente  = credEntry.getKey();
                    String password = credEntry.getValue();

                    ZipEntry entry = new ZipEntry(cartella + utente.getUsername() + ".txt");
                    zos.putNextEntry(entry);
                    zos.write(buildContenutoTxt(
                            utente.getNome() + " " + utente.getCognome(),
                            utente.getUsername(), password).getBytes());
                    zos.closeEntry();
                }
            }
        } catch (IOException e) {
            throw new RuntimeException("Errore generazione ZIP credenziali massivo per job " + jobId, e);
        }

        log.info("ZIP credenziali massivo generato: {}", zipPath);
        return zipPath.toString();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public int pulisciScaduti() {
        Instant soglia = Instant.now().minus(scadenzaOre, ChronoUnit.HOURS);
        int[] eliminati = {0};

        try {
            Files.walkFileTree(baseDir, new SimpleFileVisitor<>() {
                @Override
                public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                    String nome = file.getFileName().toString();
                    if ((nome.endsWith(".txt") || nome.endsWith(".zip"))
                            && attrs.creationTime().toInstant().isBefore(soglia)) {
                        Files.delete(file);
                        eliminati[0]++;
                        log.debug("File credenziali scaduto eliminato: {}", file);
                    }
                    return FileVisitResult.CONTINUE;
                }
            });
        } catch (IOException e) {
            log.error("Errore durante la pulizia dei file credenziali scaduti: {}", e.getMessage(), e);
        }

        log.info("Pulizia credenziali completata: {} file eliminati", eliminati[0]);
        return eliminati[0];
    }

    private String buildContenutoTxt(String nomeCompleto, String username, String password) {
        return """
                ITS Register - Credenziali di Accesso
                =====================================

                Nome e Cognome : %s
                Username       : %s
                Password       : %s

                ATTENZIONE: al primo accesso sarà richiesto il cambio password obbligatorio.

                Conservare questo documento in luogo sicuro ed eliminarlo dopo il primo accesso.
                """.formatted(nomeCompleto, username, password);
    }
}
