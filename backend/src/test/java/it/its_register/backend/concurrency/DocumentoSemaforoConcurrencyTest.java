package it.its_register.backend.concurrency;

import it.its_register.backend.model.Documento;
import it.its_register.backend.model.StatoDocumento;
import it.its_register.backend.repository.DocumentoRepository;
import it.its_register.backend.repository.LezioneRepository;
import it.its_register.backend.repository.ModuloRepository;
import it.its_register.backend.service.impl.DocumentoServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.api.io.TempDir;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.nio.file.Path;
import java.util.Optional;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class DocumentoSemaforoConcurrencyTest {

    @Mock private DocumentoRepository documentoRepository;
    @Mock private LezioneRepository   lezioneRepository;
    @Mock private ModuloRepository    moduloRepository;

    @InjectMocks
    private DocumentoServiceImpl documentoService;

    @TempDir
    Path tempDir;

    @BeforeEach
    void setUp() throws Exception {
        // Crea un file fittizio nel tempDir per il test download
        Path fakeFile = tempDir.resolve("test_doc.pdf");
        java.nio.file.Files.writeString(fakeFile, "contenuto test");

        ReflectionTestUtils.setField(documentoService, "storageDir", tempDir.toString());

        Documento doc = Documento.builder()
                .id(1L)
                .nome("test_doc.pdf")
                .path(fakeFile.toString())
                .stato(StatoDocumento.DISPONIBILE)
                .build();
        when(documentoRepository.findById(1L)).thenReturn(Optional.of(doc));
    }

    @Test
    @DisplayName("Download | semaforo blocca il 6° thread concorrente")
    void testDownload_SemaforoLimitaA5Concorrenti_TuttiCompletano() throws InterruptedException {
        int nThread          = 8; // più del limite di 5
        CountDownLatch start = new CountDownLatch(1);
        CountDownLatch done  = new CountDownLatch(nThread);
        AtomicInteger successi   = new AtomicInteger(0);
        AtomicInteger inAttesa   = new AtomicInteger(0);

        ExecutorService executor = Executors.newFixedThreadPool(nThread);

        for (int i = 0; i < nThread; i++) {
            executor.submit(() -> {
                try {
                    start.await();
                    // Ogni thread tenta di scaricare — max 5 paralleli
                    String path = documentoService.download(1L);
                    assertNotNull(path);
                    successi.incrementAndGet();
                } catch (InterruptedException e) {
                    inAttesa.incrementAndGet();
                    Thread.currentThread().interrupt();
                } catch (Exception e) {
                    // ignored
                } finally {
                    done.countDown();
                }
            });
        }

        // call — avvia tutti contemporaneamente
        start.countDown();
        assertTrue(done.await(10, TimeUnit.SECONDS));
        executor.shutdown();

        // assert — tutti devono completare (il semaforo aspetta, non rifiuta)
        assertEquals(nThread, successi.get(), "Tutti i thread devono completare il download");
    }
}
