package it.its_register.backend.service;

import it.its_register.backend.mapper.DocumentoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.DocumentoServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.api.io.TempDir;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.util.ReflectionTestUtils;

import java.nio.file.Path;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Test per il percorso di upload asincrono in {@link DocumentoServiceImpl}.
 * <p>
 * Verifica che il metodo {@code upload()} completi senza bloccare il chiamante
 * e che le chiamate concorrenti non corrompano i dati reciprocamente.
 * </p>
 */
@ExtendWith(MockitoExtension.class)
class FileSharingServiceImplTest {

    @Mock private DocumentoRepository  documentoRepository;
    @Mock private LezioneRepository    lezioneRepository;
    @Mock private ModuloRepository     moduloRepository;
    @Mock private DocumentoMapper      documentoMapper;

    @InjectMocks
    private DocumentoServiceImpl documentoService;

    @TempDir
    Path tempDir;

    // ----------------------------------------------------------------
    // upload() — verifica completamento senza blocco
    // ----------------------------------------------------------------

    @Test
    @DisplayName("upload | percorso asincrono | completamento entro il timeout")
    void testUpload_AsyncPath_CompletaEntroTimeout() throws Exception {
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());

        CountDownLatch firstSaveLatch = new CountDownLatch(1);
        when(documentoRepository.save(any(Documento.class))).thenAnswer(inv -> {
            firstSaveLatch.countDown();
            Documento d = inv.getArgument(0);
            d.setId(1L);
            return d;
        });
        when(documentoMapper.toDto(any(Documento.class))).thenReturn(null);

        MockMultipartFile file = new MockMultipartFile(
                "file", "async-nonblock.pdf", "application/pdf", "bytes".getBytes());

        // In test unitario il proxy @Async non è attivo: l'esecuzione è sincrona.
        // Il metodo deve completare entro 2 secondi: nessun deadlock o blocco indefinito.
        ExecutorService exec = Executors.newSingleThreadExecutor();
        AtomicInteger done = new AtomicInteger(0);

        exec.submit(() -> {
            try {
                documentoService.upload(file, null, null);
                done.set(1);
            } catch (Exception e) {
                done.set(-1);
            }
        });
        exec.shutdown();

        boolean finished = exec.awaitTermination(2, TimeUnit.SECONDS);
        assertTrue(finished, "upload() deve completare entro 2s senza bloccare indefinitamente");
        assertEquals(1, done.get(), "upload() deve completare senza eccezioni");
    }

    // ----------------------------------------------------------------
    // upload() — tre chiamate concorrenti non si corrompono
    // ----------------------------------------------------------------

    @Test
    @DisplayName("upload | 3 chiamate concorrenti | nessuna eccezione e conteggio salvataggi corretto")
    void testUpload_TreConcorrenti_NessunaCorruzione() throws Exception {
        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());

        AtomicInteger saveCount = new AtomicInteger(0);
        when(documentoRepository.save(any(Documento.class))).thenAnswer(inv -> {
            saveCount.incrementAndGet();
            Documento d = inv.getArgument(0);
            d.setId((long) saveCount.get());
            return d;
        });
        when(documentoMapper.toDto(any(Documento.class))).thenReturn(null);

        int nCalls = 3;
        CountDownLatch start = new CountDownLatch(1);
        CountDownLatch done = new CountDownLatch(nCalls);
        AtomicInteger errors = new AtomicInteger(0);
        ExecutorService pool = Executors.newFixedThreadPool(nCalls);

        for (int i = 0; i < nCalls; i++) {
            final int idx = i;
            pool.submit(() -> {
                try {
                    start.await();
                    MockMultipartFile f = new MockMultipartFile(
                            "file", "doc" + idx + ".pdf", "application/pdf",
                            ("content" + idx).getBytes());
                    documentoService.upload(f, null, null);
                } catch (Exception e) {
                    errors.incrementAndGet();
                } finally {
                    done.countDown();
                }
            });
        }

        start.countDown();
        assertTrue(done.await(10, TimeUnit.SECONDS), "I 3 upload concorrenti devono completare entro 10s");
        pool.shutdown();

        assertEquals(0, errors.get(), "Nessun upload deve lanciare eccezioni");
        // Ogni upload chiama save due volte (UPLOADING + DISPONIBILE): totale 6 salvataggi
        assertEquals(nCalls * 2, saveCount.get(),
                "Ogni upload deve chiamare save esattamente due volte (UPLOADING e DISPONIBILE)");
    }
}
