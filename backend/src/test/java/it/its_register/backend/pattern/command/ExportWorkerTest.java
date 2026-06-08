package it.its_register.backend.pattern.command;

import it.its_register.backend.dto.ExportNotificaWs;
import it.its_register.backend.model.ExportJob;
import it.its_register.backend.model.StatoExport;
import it.its_register.backend.repository.ExportJobRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.junit.jupiter.api.io.TempDir;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.messaging.simp.SimpMessagingTemplate;

import java.nio.file.Path;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per {@link ExportWorker}: verifica che la notifica push WebSocket
 * venga pubblicata correttamente al termine del job (DONE o ERROR).
 */
@ExtendWith(MockitoExtension.class)
class ExportWorkerTest {

    @TempDir
    Path tempDir;

    @Mock ExportQueue            exportQueue;
    @Mock ExportJobRepository    exportJobRepository;
    @Mock SimpMessagingTemplate  messagingTemplate;

    ExportWorker worker;

    @BeforeEach
    void setUp() {
        worker = new ExportWorker(exportQueue, exportJobRepository, messagingTemplate, tempDir.toString());
    }

    @Test
    @DisplayName("run | comando completato con successo: pubblica notifica WS stato DONE senza errore")
    void testRun_ComandoDone_InviaNotificaWsDone() throws InterruptedException {
        // setup
        String jobId = "job-uuid-done";
        ExportJob job = ExportJob.builder().id(jobId).stato(StatoExport.PENDING).build();

        when(exportQueue.take())
                .thenReturn(buildCommand(jobId, () -> new byte[]{1, 2, 3}))
                .thenThrow(new InterruptedException("fine loop"));
        when(exportJobRepository.findById(jobId)).thenReturn(Optional.of(job));
        when(exportJobRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        // esegui il worker in un thread separato (come fa ExportWorkerPool)
        Thread t = new Thread(worker);
        t.start();
        t.join(5_000);

        // assert — convertAndSend chiamato esattamente una volta per il topic del job
        ArgumentCaptor<ExportNotificaWs> captor = ArgumentCaptor.forClass(ExportNotificaWs.class);
        verify(messagingTemplate).convertAndSend(eq("/topic/export/" + jobId), captor.capture());

        ExportNotificaWs notifica = captor.getValue();
        assertEquals(jobId,  notifica.getJobId());
        assertEquals("DONE", notifica.getStato());
        assertNull(notifica.getErrore());
    }

    @Test
    @DisplayName("run | comando fallito con eccezione: pubblica notifica WS stato ERROR con messaggio")
    void testRun_ComandoError_InviaNotificaWsError() throws InterruptedException {
        // setup
        String jobId = "job-uuid-error";
        ExportJob job = ExportJob.builder().id(jobId).stato(StatoExport.PENDING).build();

        when(exportQueue.take())
                .thenReturn(buildCommand(jobId, () -> { throw new RuntimeException("errore export"); }))
                .thenThrow(new InterruptedException("fine loop"));
        when(exportJobRepository.findById(jobId)).thenReturn(Optional.of(job));
        when(exportJobRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        // esegui
        Thread t = new Thread(worker);
        t.start();
        t.join(5_000);

        // assert — notifica con stato ERROR e messaggio dell'eccezione
        ArgumentCaptor<ExportNotificaWs> captor = ArgumentCaptor.forClass(ExportNotificaWs.class);
        verify(messagingTemplate).convertAndSend(eq("/topic/export/" + jobId), captor.capture());

        ExportNotificaWs notifica = captor.getValue();
        assertEquals(jobId,          notifica.getJobId());
        assertEquals("ERROR",        notifica.getStato());
        assertEquals("errore export", notifica.getErrore());
    }

    @FunctionalInterface
    interface CommandBody {
        byte[] execute();
    }

    private ExportCommand buildCommand(String jobId, CommandBody body) {
        return new ExportCommand() {
            @Override public byte[] execute() { return body.execute(); }
            @Override public String getJobId() { return jobId; }
        };
    }
}
