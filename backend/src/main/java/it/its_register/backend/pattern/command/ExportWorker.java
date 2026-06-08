package it.its_register.backend.pattern.command;

import it.its_register.backend.dto.ExportNotificaWs;
import it.its_register.backend.model.StatoExport;
import it.its_register.backend.repository.ExportJobRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.messaging.simp.SimpMessagingTemplate;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;

/**
 * Worker Runnable che consuma comandi dalla {@link ExportQueue} e li esegue.
 * <p>
 * Ciclo di vita: avviato dall'{@link ExportWorkerPool} al boot, gira in loop
 * finché non viene interrotto. Per ogni comando:
 * <ol>
 *   <li>Aggiorna lo stato del job su DB a RUNNING</li>
 *   <li>Esegue il Command (recupero dati + serializzazione XLSX)</li>
 *   <li>Salva il file su filesystem con path univoco (UUID)</li>
 *   <li>Aggiorna lo stato a DONE con il path del file</li>
 *   <li>Invia una notifica push STOMP su {@code /topic/export/{jobId}}</li>
 * </ol>
 * In caso di eccezione aggiorna lo stato a ERROR e invia comunque la notifica
 * push con il messaggio di errore.
 * </p>
 */
@Slf4j
@RequiredArgsConstructor
public class ExportWorker implements Runnable {

    private final ExportQueue exportQueue;
    private final ExportJobRepository exportJobRepository;
    private final SimpMessagingTemplate messagingTemplate;
    private final String storageDir;

    @Override
    public void run() {
        log.info("ExportWorker avviato: {}", Thread.currentThread().getName());

        while (!Thread.currentThread().isInterrupted()) {
            try {
                // Blocca finché non c'è un comando da elaborare
                ExportCommand command = exportQueue.take();
                String jobId = command.getJobId();

                log.info("Elaborazione export jobId={} avviata", jobId);

                // Segna il job come in elaborazione
                exportJobRepository.findById(jobId).ifPresent(job -> {
                    job.setStato(StatoExport.RUNNING);
                    exportJobRepository.save(job);
                });

                try {
                    byte[] risultato = command.execute();

                    // Salva il file con path univoco, il jobId garantisce no race condition
                    Path dir = Paths.get(storageDir, "exports");
                    Files.createDirectories(dir);
                    Path filePath = dir.resolve(jobId + ".xlsx");
                    Files.write(filePath, risultato);

                    // Aggiorna stato a DONE
                    exportJobRepository.findById(jobId).ifPresent(job -> {
                        job.setStato(StatoExport.DONE);
                        job.setPathFile(filePath.toString());
                        job.setDataCompletamento(LocalDateTime.now());
                        exportJobRepository.save(job);
                    });

                    log.info("Export jobId={} completato, file: {}", jobId, filePath);

                    inviaNotifica(jobId, StatoExport.DONE, null);

                } catch (Exception e) {
                    log.error("Export jobId={} fallito: {}", jobId, e.getMessage(), e);
                    exportJobRepository.findById(jobId).ifPresent(job -> {
                        job.setStato(StatoExport.ERROR);
                        job.setErrore(e.getMessage());
                        job.setDataCompletamento(LocalDateTime.now());
                        exportJobRepository.save(job);
                    });

                    inviaNotifica(jobId, StatoExport.ERROR, e.getMessage());
                }

            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                log.info("ExportWorker interrotto: {}", Thread.currentThread().getName());
            }
        }
    }

    /**
     * Invia la notifica di completamento sul topic STOMP dedicato al job.
     * <p>
     * Il topic {@code /topic/export/{jobId}} è dedicato al singolo job:
     * solo il client che ha avviato l'export si sottoscrive a quel topic,
     * identificato dall'UUID imprevedibile ricevuto nella risposta 202.
     * </p>
     *
     * @param jobId     identificativo del job
     * @param stato     stato terminale (DONE o ERROR)
     * @param errore    messaggio di errore, {@code null} se DONE
     */
    private void inviaNotifica(String jobId, StatoExport stato, String errore) {
        try {
            ExportNotificaWs notifica = ExportNotificaWs.builder()
                    .jobId(jobId)
                    .stato(stato.name())
                    .errore(errore)
                    .build();
            messagingTemplate.convertAndSend("/topic/export/" + jobId, notifica);
            log.debug("Notifica WS inviata: jobId={} stato={}", jobId, stato);
        } catch (Exception e) {
            // La notifica WS fallisce, il client usa il fallback REST
            log.warn("Invio notifica WS fallito per jobId={}: {}", jobId, e.getMessage());
        }
    }
}
