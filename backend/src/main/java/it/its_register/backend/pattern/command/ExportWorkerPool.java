package it.its_register.backend.pattern.command;

import it.its_register.backend.repository.ExportJobRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Component;

import jakarta.annotation.PreDestroy;

import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Pool di thread nativo Java per l'elaborazione asincrona degli export.
 * <p>
 * CRITICO: usa {@link ThreadPoolExecutor} direttamente — NON il wrapper Spring
 * {@code ThreadPoolTaskExecutor} — perché il pattern Command deve essere
 * implementato manualmente senza delega al framework.
 * </p>
 * <p>
 * Al boot crea e avvia i worker; allo shutdown chiama {@link #shutdown()}
 * per permettere ai worker in esecuzione di completare prima di fermarsi.
 * Ogni worker riceve il {@link SimpMessagingTemplate} per inviare la notifica
 * push STOMP al termine del job (DONE o ERROR).
 * </p>
 */
@Slf4j
@Component
public class ExportWorkerPool {

    private final ThreadPoolExecutor executor;
    private final ExportQueue exportQueue;
    private final ExportJobRepository exportJobRepository;
    private final String storageDir;
    private final int shutdownTimeoutSeconds;

    public ExportWorkerPool(
            ExportQueue exportQueue,
            ExportJobRepository exportJobRepository,
            SimpMessagingTemplate messagingTemplate,
            @Value("${app.export.thread-pool.core-size:4}") int coreSize,
            @Value("${app.export.thread-pool.max-size:8}") int maxSize,
            @Value("${app.export.thread-pool.keep-alive-seconds:60}") int keepAlive,
            @Value("${app.export.thread-pool.shutdown-timeout-seconds:30}") int shutdownTimeoutSeconds,
            @Value("${storage.files.base-directory:./uploads/files}") String storageDir) {

        this.exportQueue = exportQueue;
        this.exportJobRepository = exportJobRepository;
        this.storageDir = storageDir;
        this.shutdownTimeoutSeconds = shutdownTimeoutSeconds;

        AtomicInteger threadCounter = new AtomicInteger(0);
        this.executor = new ThreadPoolExecutor(
                coreSize, maxSize,
                keepAlive, TimeUnit.SECONDS,
                new LinkedBlockingQueue<>(50),
                r -> new Thread(r, "export-worker-" + threadCounter.getAndIncrement())
        );

        // Avvia i worker al boot — ogni worker gira in loop prelevando dalla coda
        for (int i = 0; i < coreSize; i++) {
            executor.execute(new ExportWorker(exportQueue, exportJobRepository, messagingTemplate, storageDir));
        }

        log.info("ExportWorkerPool avviato con {} worker core, max {}", coreSize, maxSize);
    }

    /**
     * Shutdown ordinato: aspetta fino al timeout configurato che i worker completino.
     * In produzione 30s, nei test override via app.export.thread-pool.shutdown-timeout-seconds.
     */
    @PreDestroy
    public void shutdown() {
        log.info("ExportWorkerPool shutdown in corso...");
        executor.shutdown();
        try {
            if (!executor.awaitTermination(shutdownTimeoutSeconds, TimeUnit.SECONDS)) {
                executor.shutdownNow();
            }
        } catch (InterruptedException e) {
            executor.shutdownNow();
            Thread.currentThread().interrupt();
        }
    }
}
