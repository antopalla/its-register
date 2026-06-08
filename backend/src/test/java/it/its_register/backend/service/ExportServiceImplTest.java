package it.its_register.backend.service;

import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.dto.response.ExportFileResult;
import it.its_register.backend.dto.response.ExportJobResponse;
import it.its_register.backend.dto.response.ExportJobStatusResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.ExportJobMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.pattern.command.CommandFactory;
import it.its_register.backend.pattern.command.ExportCommand;
import it.its_register.backend.pattern.command.ExportQueue;
import it.its_register.backend.repository.ExportJobRepository;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.ExportServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;
import java.nio.file.Files;
import java.nio.file.Path;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class ExportServiceImplTest {

    @Mock private ExportJobRepository exportJobRepository;
    @Mock private CommandFactory commandFactory;
    @Mock private ExportQueue         exportQueue;
    @Mock private ExportJobMapper     exportJobMapper;
    @Mock private CurrentUserService  currentUserService;

    @InjectMocks
    private ExportServiceImpl exportService;

    @BeforeEach
    void setUp() {
        // stub condivisi solo dove necessario — spostati nei singoli test per strictness Mockito
    }

    @Test
    @DisplayName("avvia | crea job PENDING, accoda command, restituisce jobId")
    void testAvvia_JobPendingCreato_ComportamentoAtteso() throws Exception {
        // setup
        when(currentUserService.getCurrentUserReference()).thenReturn(new Utente());
        ExportCommand mockCommand = mock(ExportCommand.class);
        when(commandFactory.create(any(), anyString())).thenReturn(mockCommand);
        when(exportJobRepository.save(any(ExportJob.class))).thenAnswer(inv -> inv.getArgument(0));
        when(exportJobMapper.toResponse(any())).thenReturn(
                ExportJobResponse.builder().stato("PENDING").build());

        ExportRequest request = ExportRequest.builder()
                .tipo(TipoExport.CALENDARIO).edizioneId(1L).build();

        // call
        ExportJobResponse response = exportService.avvia(request);

        // assert
        assertEquals("PENDING", response.getStato());
        verify(exportJobRepository).save(any(ExportJob.class));
        verify(exportQueue).put(mockCommand);
    }

    @Test
    @DisplayName("stato | restituisce status corrente del job")
    void testStato_Success_OperazioneRiuscita() throws Exception {
        // setup
        ExportJob job = ExportJob.builder().id("uuid-123").stato(StatoExport.RUNNING).build();
        when(exportJobRepository.findById("uuid-123")).thenReturn(Optional.of(job));
        when(exportJobMapper.toStatusResponse(job)).thenReturn(
                ExportJobStatusResponse.builder().jobId("uuid-123").stato("RUNNING").build());

        // call
        ExportJobStatusResponse status = exportService.stato("uuid-123");

        // assert
        assertEquals("RUNNING", status.getStato());
    }

    @Test
    @DisplayName("stato | job non trovato lancia ResourceNotFoundException")
    void testStato_NonTrovato_LanciaResourceNotFoundException() {
        // setup
        when(exportJobRepository.findById("inesistente")).thenReturn(Optional.empty());

        // call + assert
         assertThrows(ResourceNotFoundException.class, () -> exportService.stato("inesistente"));
     }

     @Test
     @DisplayName("download - job non trovato | ResourceNotFoundException")
     void testDownload_NotFound_LanciaResourceNotFoundException() {
         // setup
         when(exportJobRepository.findById("inesistente")).thenReturn(Optional.empty());

         // call + assert
         assertThrows(ResourceNotFoundException.class, () -> exportService.download("inesistente"));
     }

     @Test
     @DisplayName("download - job DONE ma file assente | ResourceNotFoundException")
     void testDownload_FileMancante_ComportamentoAtteso() throws Exception {
         // setup — job DONE ma pathFile nullo
         ExportJob job = ExportJob.builder().id("uuid-done").stato(StatoExport.DONE)
                 .pathFile(null).tipo(it.its_register.backend.model.TipoExport.CALENDARIO).build();
         when(exportJobRepository.findById("uuid-done")).thenReturn(Optional.of(job));

         // call + assert: pathFile nullo, file non trovato
         assertThrows(ResourceNotFoundException.class, () -> exportService.download("uuid-done"));
     }

    @Test
    @DisplayName("download | job non completato")
    void testDownload_JobNonCompletato_ComportamentoAtteso() {
        ExportJob job = ExportJob.builder().id("uuid-run").stato(StatoExport.RUNNING).build();
        when(exportJobRepository.findById("uuid-run")).thenReturn(Optional.of(job));

        assertThrows(ValidationException.class, () -> exportService.download("uuid-run"));
    }

    @Test
    @DisplayName("download | job completato con file presente")
    void testDownload_Success_OperazioneRiuscita() throws Exception {
        Path tempFile = Files.createTempFile("export-job", ".xlsx");
        ExportJob job = ExportJob.builder()
                .id("uuid-done")
                .stato(StatoExport.DONE)
                .tipo(TipoExport.CALENDARIO)
                .pathFile(tempFile.toString())
                .build();
        when(exportJobRepository.findById("uuid-done")).thenReturn(Optional.of(job));

        ExportFileResult result = exportService.download("uuid-done");

        assertEquals("export_calendario_uuid-done.xlsx", result.nomeFile());
        assertEquals(tempFile.toString(), ((org.springframework.core.io.FileSystemResource) result.resource()).getPath());
    }

    @Test
    @DisplayName("avvia | interruzione durante l'accodamento")
    void testAvvia_InterrottoDuranteAccodamento_ComportamentoAtteso() throws Exception {
        when(currentUserService.getCurrentUserReference()).thenReturn(new Utente());
        ExportCommand command = mock(ExportCommand.class);
        when(commandFactory.create(any(), anyString())).thenReturn(command);
        when(exportJobRepository.save(any(ExportJob.class))).thenAnswer(inv -> inv.getArgument(0));
        doThrow(new InterruptedException("stop")).when(exportQueue).put(command);

        assertThrows(RuntimeException.class, () -> exportService.avvia(
                ExportRequest.builder().tipo(TipoExport.CALENDARIO).edizioneId(1L).build()));
        assertTrue(Thread.currentThread().isInterrupted());
        Thread.interrupted();
    }
}
