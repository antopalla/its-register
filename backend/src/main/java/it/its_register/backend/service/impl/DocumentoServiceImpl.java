package it.its_register.backend.service.impl;

import it.its_register.backend.dto.response.DocumentoResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.DocumentoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.DocumentoService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.*;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Semaphore;

/**
 * Implementazione di {@link DocumentoService} per upload e download dei documenti.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class DocumentoServiceImpl implements DocumentoService {

    private final DocumentoRepository  documentoRepository;
    private final LezioneRepository    lezioneRepository;
    private final ModuloRepository     moduloRepository;
    private final DocumentoMapper      documentoMapper;

    @Value("${storage.files.base-directory:./uploads/files}")
    private String storageDir;

    /**
     * ConcurrentHashMap lazily inizializzata — un Semaphore per file,
     * max 5 download paralleli per documento.
     */
    private final ConcurrentHashMap<String, Semaphore> semaforiDownload = new ConcurrentHashMap<>();

    /**
     * {@inheritDoc}
     * Upload sincrono: la scrittura avviene sul thread del chiamante,
     * garantendo la propagazione del SecurityContext Spring (contesto JWT del DOCENTE).
     */
    @Override
    @Transactional
    public DocumentoResponse upload(MultipartFile file, Long lezioneId, Long moduloId) {
        Documento documento = Documento.builder()
                .nome(file.getOriginalFilename())
                .mimeType(file.getContentType())
                .dimensione(file.getSize())
                .stato(StatoDocumento.UPLOADING)
                .build();

        if (lezioneId != null) {
            Lezione lezione = lezioneRepository.findById(lezioneId)
                    .orElseThrow(() -> new ResourceNotFoundException("Lezione", lezioneId));
            documento.setLezione(lezione);
        }
        if (moduloId != null) {
            Modulo modulo = moduloRepository.findById(moduloId)
                    .orElseThrow(() -> new ResourceNotFoundException("Modulo", moduloId));
            documento.setModulo(modulo);
        }

        documentoRepository.save(documento);

        // Pulizia del filename
        String rawName = file.getOriginalFilename();
        String baseName = (rawName != null)
                ? Paths.get(rawName).getFileName().toString()
                : "unnamed";
        if (!baseName.matches("[\\w. \\-]+")) {
            baseName = "upload";
        }
        String nomeFile   = UUID.randomUUID() + "_" + baseName;

        // Scrittura atomica: .tmp poi rename
        Path dir       = Paths.get(storageDir);
        Path tmp       = dir.resolve(nomeFile + ".tmp");
        Path definitivo = dir.resolve(nomeFile);
        // Verifica finale: il path risolto deve stare dentro storageDir
        if (!definitivo.normalize().startsWith(dir.normalize())) {
            throw new IllegalArgumentException("Filename non sicuro: " + rawName);
        }
        try {
            Files.createDirectories(dir);

            Files.write(tmp, file.getBytes());
            Files.move(tmp, definitivo, StandardCopyOption.REPLACE_EXISTING);

            // Aggiorna stato solo al completamento
            documento.setPath(definitivo.toString());
            documento.setStato(StatoDocumento.DISPONIBILE);
            documentoRepository.save(documento);

            log.info("Upload completato: id={}, file={}", documento.getId(), nomeFile);
            return documentoMapper.toDto(documento);
        } catch (java.io.IOException e) {
            // Cleanup del .tmp
            try { Files.deleteIfExists(tmp); } catch (java.io.IOException ignored) {}
            // La transazione verrà rollbackata automaticamente da Spring
            throw new RuntimeException("Errore upload file per documento id=" + documento.getId(), e);
        }
    }

    /**
     * {@inheritDoc}
     * Limita i download paralleli con un Semaphore per file (max 5 concurrent).
     */
    @Override
    public String download(Long documentoId) {
        Documento documento = documentoRepository.findById(documentoId)
                .orElseThrow(() -> new ResourceNotFoundException("Documento", documentoId));

        if (documento.getPath() == null || documento.getStato() != StatoDocumento.DISPONIBILE) {
            throw new ResourceNotFoundException("File non disponibile per il documento", documentoId);
        }

        // computeIfAbsent è atomico — crea il semaforo solo se non esiste ancora
        Semaphore semaforo = semaforiDownload.computeIfAbsent(
                documento.getPath(), k -> new Semaphore(5));

        semaforo.acquireUninterruptibly();
        try {
            return documento.getPath();
        } finally {
            semaforo.release();
        }
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public void elimina(Long documentoId) {
        Documento documento = documentoRepository.findById(documentoId)
                .orElseThrow(() -> new ResourceNotFoundException("Documento", documentoId));

        String filePath = documento.getPath();
        documentoRepository.delete(documento);

        if (filePath == null || filePath.isBlank()) {
            log.info("Documento eliminato senza file associato: id={}", documentoId);
            return;
        }

        Path path = Paths.get(filePath).normalize();
        Path baseDir = Paths.get(storageDir).normalize().toAbsolutePath();
        Path absolutePath = path.toAbsolutePath();
        if (!absolutePath.startsWith(baseDir)) {
            throw new IllegalArgumentException("Path documento non sicuro: " + filePath);
        }

        semaforiDownload.remove(filePath);

        try {
            Files.deleteIfExists(absolutePath);
            log.info("Documento eliminato: id={}, file={}", documentoId, absolutePath.getFileName());
        } catch (java.io.IOException e) {
            throw new RuntimeException("Errore eliminazione file per documento id=" + documentoId, e);
        }
    }

    /** {@inheritDoc} */
    @Override
    public List<DocumentoResponse> ottieniPerLezione(Long lezioneId) {
        return documentoMapper.toDtoList(documentoRepository.findByLezioneId(lezioneId));
    }

    /** {@inheritDoc} */
    @Override
    public List<DocumentoResponse> ottieniMaterialiLezione(Long lezioneId) {
        return documentoMapper.toDtoList(
                documentoRepository.findByLezioneIdAndStato(lezioneId, StatoDocumento.DISPONIBILE));
    }

    /** {@inheritDoc} */
    @Override
    public List<DocumentoResponse> ottieniPerModulo(Long moduloId) {
        return documentoMapper.toDtoList(documentoRepository.findByModuloId(moduloId));
    }
}
