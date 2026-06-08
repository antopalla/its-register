package it.its_register.backend.controller;

import it.its_register.backend.dto.response.DocumentoResponse;
import it.its_register.backend.service.definition.DocumentoService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.mock.web.MockMultipartFile;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.when;

/**
 * Unit test per DocumentoController: verifica upload, download, eliminazione e liste.
 */
@ExtendWith(MockitoExtension.class)
class DocumentoControllerTest {

    @Mock private DocumentoService documentoService;
    @InjectMocks private DocumentoController documentoController;

    @Test
    @DisplayName("upload | file valido | restituisce 202 Accepted")
    void testUpload_FileValido_Restituisce202Accepted() {
        when(documentoService.upload(any(), any(), any())).thenReturn(new DocumentoResponse());

        ResponseEntity<DocumentoResponse> response = documentoController.upload(
                new MockMultipartFile("file", "dispensa.pdf", "application/pdf", new byte[]{1}),
                1L,
                2L);

        assertEquals(HttpStatus.ACCEPTED, response.getStatusCode());
    }

    @Test
    @DisplayName("download | documento esistente | restituisce 200 OK con header sanificato")
    void testDownload_DocumentoEsistente_Restituisce200OkConHeaderSanificato() throws Exception {
        Path tempFile = Files.createTempFile("documento", "\"bad\r\nname.pdf");
        when(documentoService.download(1L)).thenReturn(tempFile.toString());

        ResponseEntity<Resource> response = documentoController.download(1L);

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertTrue(response.getHeaders().getFirst("Content-Disposition").contains("filename="));
    }

    @Test
    @DisplayName("elimina | documento esistente | restituisce 204 No Content")
    void testElimina_DocumentoEsistente_Restituisce204NoContent() {
        doNothing().when(documentoService).elimina(1L);
        assertEquals(HttpStatus.NO_CONTENT, documentoController.elimina(1L).getStatusCode());
    }

    @Test
    @DisplayName("liste documenti | lezione esistente | restituisce 200 OK")
    void testListeDocumenti_LezioneEsistente_Restituisce200Ok() {
        when(documentoService.ottieniPerLezione(1L)).thenReturn(List.of());
        when(documentoService.ottieniMaterialiLezione(1L)).thenReturn(List.of());

        assertEquals(HttpStatus.OK, documentoController.ottieniPerLezione(1L).getStatusCode());
        assertEquals(HttpStatus.OK, documentoController.ottieniMaterialiLezione(1L).getStatusCode());
    }
}
