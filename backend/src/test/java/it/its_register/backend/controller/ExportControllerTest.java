package it.its_register.backend.controller;

import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.dto.response.ExportJobResponse;
import it.its_register.backend.dto.response.ExportJobStatusResponse;
import it.its_register.backend.dto.response.ExportFileResult;
import it.its_register.backend.model.TipoExport;
import it.its_register.backend.service.definition.ExportService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.core.io.ByteArrayResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per ExportController: verifica avvio job, stato e download del file generato.
 */
@ExtendWith(MockitoExtension.class)
class ExportControllerTest {

    @Mock  private ExportService     exportService;
    @InjectMocks private ExportController exportController;

    @Test
    @DisplayName("avvia | richiesta export valida | restituisce 202 Accepted con jobId")
    void testAvvia_RichiestaExportValida_Restituisce202AcceptedConJobId() throws Exception {
        when(exportService.avvia(any())).thenReturn(
                ExportJobResponse.builder().jobId("uuid-123").stato("PENDING").build());

        ResponseEntity<ExportJobResponse> result = exportController.avvia(
                ExportRequest.builder().tipo(TipoExport.CALENDARIO).edizioneId(1L).build());

        // verifica 202, non 200
        assertEquals(HttpStatus.ACCEPTED, result.getStatusCode());
        assertEquals("uuid-123", result.getBody().getJobId());
        assertEquals("PENDING", result.getBody().getStato());
    }

    @Test
    @DisplayName("stato | jobId valido | restituisce 200 OK con stato corrente")
    void testStato_JobIdValido_Restituisce200OkConStatoCorrente() throws Exception {
        when(exportService.stato("uuid-123")).thenReturn(
                ExportJobStatusResponse.builder().jobId("uuid-123").stato("RUNNING").build());

        ResponseEntity<ExportJobStatusResponse> result = exportController.stato("uuid-123");

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals("RUNNING", result.getBody().getStato());
    }

    @Test
    @DisplayName("download | job completato | restituisce 200 OK con file")
    void testDownload_JobCompletato_Restituisce200OkConFile() {
        Resource resource = new ByteArrayResource(new byte[]{1, 2, 3});
        when(exportService.download("uuid-123")).thenReturn(new ExportFileResult(
                "report.xlsx",
                "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                resource));

        ResponseEntity<Resource> result = exportController.download("uuid-123");

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals(resource, result.getBody());
        assertEquals("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                result.getHeaders().getContentType().toString());
    }
}
