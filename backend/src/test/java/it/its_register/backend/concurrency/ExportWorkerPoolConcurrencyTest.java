package it.its_register.backend.concurrency;

import it.its_register.backend.pattern.command.ExportCommand;
import it.its_register.backend.pattern.command.ExportQueue;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.nio.file.Path;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test di concorrenza per ExportWorkerPool.
 * <p>
 * Verifica che N chiamate simultanee a ExportCommand.execute() vengano completate senza
 * corruzione dei dati quando gestite tramite un ThreadPoolExecutor — lo stesso pattern
 * utilizzato da {@link it.its_register.backend.pattern.command.ExportWorkerPool} a runtime.
 * </p>
 */
class ExportWorkerPoolConcurrencyTest {

    @TempDir
    Path tempDir;

    @Test
    @DisplayName("ExportWorkerPool | 5 comandi concorrenti completano senza corruzione")
    void testExportWorkerPool_ComandiConcorrenti_NessunaCorruzione() throws InterruptedException {
        // Replica il ThreadPoolExecutor usato da ExportWorkerPool
        int nComandi = 5;
        ThreadPoolExecutor executor = new ThreadPoolExecutor(
                nComandi, nComandi,
                60L, TimeUnit.SECONDS,
                new LinkedBlockingQueue<>(50),
                r -> new Thread(r, "export-test-worker-" + System.nanoTime())
        );

        CountDownLatch startGate = new CountDownLatch(1);
        CountDownLatch doneLatch = new CountDownLatch(nComandi);
        CopyOnWriteArrayList<String> results = new CopyOnWriteArrayList<>();
        AtomicReference<Throwable> firstError = new AtomicReference<>(null);

        for (int i = 0; i < nComandi; i++) {
            final String jobId = "job-" + i;
            executor.submit(() -> {
                try {
                    startGate.await(); // tutti partono contemporaneamente
                    ExportCommand cmd = buildMockCommand(jobId);
                    byte[] output = cmd.execute();
                assertNotNull(output, "execute() non deve restituire null per jobId=" + jobId);
                    results.add(jobId + ":" + output.length);
                } catch (Throwable t) {
                    firstError.compareAndSet(null, t);
                } finally {
                    doneLatch.countDown();
                }
            });
        }

        // Rilascia tutti i thread contemporaneamente
        startGate.countDown();

        // Aspetta che tutti completino entro 15 secondi
        boolean completed = doneLatch.await(15, TimeUnit.SECONDS);
        executor.shutdownNow();

        // assert — nessuna eccezione, tutti i job completati, nessuna corruzione
        assertTrue(completed, "Tutti i 5 comandi devono completare entro 15s");
        assertNull(firstError.get(), "Nessun thread deve lanciare eccezioni: " + firstError.get());
        assertEquals(nComandi, results.size(),
                "Ogni comando deve produrre esattamente 1 risultato, nessuna perdita ne duplicazione");

        // Verifica che ogni jobId sia univoco nei risultati (no corruzione per race condition)
        long uniqueJobs = results.stream()
                .map(r -> r.split(":")[0])
                .distinct()
                .count();
        assertEquals(nComandi, uniqueJobs, "Tutti i jobId devono essere distinti - nessuna corruzione");
    }

    @Test
    @DisplayName("ExportQueue | submit e take concorrenti con ThreadPoolExecutor non perdono comandi")
    void testExportQueue_ConThreadPoolExecutor_NessunaPerdita() throws InterruptedException {
        int nComandi = 10;
        ExportQueue queue = new ExportQueue();
        CopyOnWriteArrayList<String> consumed = new CopyOnWriteArrayList<>();
        CountDownLatch startGate = new CountDownLatch(1);
        CountDownLatch doneLatch = new CountDownLatch(nComandi);

        // Produttore: pubblica nComandi comandi sulla coda
        Thread producer = new Thread(() -> {
            try {
                startGate.await();
                for (int i = 0; i < nComandi; i++) {
                    queue.put(buildMockCommand("qjob-" + i));
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        });

        // Consumatori: 3 thread competono per prelevare dalla coda
        for (int c = 0; c < 3; c++) {
            Thread consumer = new Thread(() -> {
                while (doneLatch.getCount() > 0) {
                    try {
                        ExportCommand cmd = queue.take();
                        consumed.add(cmd.getJobId());
                        doneLatch.countDown();
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                        return;
                    }
                }
            });
            consumer.setDaemon(true);
            consumer.start();
        }

        producer.start();
        startGate.countDown();

        assertTrue(doneLatch.await(10, TimeUnit.SECONDS),
                "Tutti i " + nComandi + " comandi devono essere consumati entro 10s");
        assertEquals(nComandi, consumed.size(), "Nessun comando deve essere perso");
    }

    /** Costruisce un ExportCommand stub con output deterministico basato sul jobId. */
    private ExportCommand buildMockCommand(String jobId) {
        return new ExportCommand() {
            @Override
            public byte[] execute() {
                // Simula elaborazione CPU-bound con output deterministico
                return ("result-" + jobId).getBytes();
            }

            @Override
            public String getJobId() {
                return jobId;
            }
        };
    }
}
