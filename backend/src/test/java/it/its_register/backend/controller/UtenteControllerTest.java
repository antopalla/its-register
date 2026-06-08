package it.its_register.backend.controller;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.dto.response.ImportResultResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.model.Ruolo;
import it.its_register.backend.service.definition.ImportazioneService;
import it.its_register.backend.service.definition.UtenteService;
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
import org.springframework.test.util.ReflectionTestUtils;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * Unit test per UtenteController: verifica CRUD utenti, importazione da Excel e download credenziali.
 */
@ExtendWith(MockitoExtension.class)
class UtenteControllerTest {

    @Mock private UtenteService utenteService;
    @Mock private ImportazioneService importazioneService;
    @InjectMocks private UtenteController utenteController;

    @Test
    @DisplayName("ottieni | nessun filtro | restituisce 200 OK con lista utenti")
    void testOttieni_NessunFiltro_Restituisce200OkConListaUtenti() {
        when(utenteService.ottieniTutti()).thenReturn(List.of());

        ResponseEntity<List<UtenteResponse>> response = utenteController.ottieni();

        assertEquals(HttpStatus.OK, response.getStatusCode());
        verify(utenteService).ottieniTutti();
    }

    @Test
    @DisplayName("ottieniTuttiAdmin | admin autenticato | restituisce 200 OK inclusi disattivi")
    void testOttieniTuttiAdmin_AdminAutenticato_Restituisce200OkInclusiDisattivi() {
        when(utenteService.ottieniTuttiInclusoDisattivi()).thenReturn(List.of());

        assertEquals(HttpStatus.OK, utenteController.ottieniTuttiAdmin().getStatusCode());
    }

    @Test
    @DisplayName("contattiChat | utente autenticato | restituisce 200 OK con contatti")
    void testContattiChat_UtenteAutenticato_Restituisce200OkConContatti() {
        when(utenteService.contattiChat()).thenReturn(List.of());

        assertEquals(HttpStatus.OK, utenteController.contattiChat().getStatusCode());
    }

    @Test
    @DisplayName("crea | dati utente validi | restituisce 201 Created")
    void testCrea_DatiUtenteValidi_Restituisce201Created() {
        when(utenteService.crea(any())).thenReturn(new CredenzialDownloadResponse());

        var response = utenteController.crea(UtenteRequest.builder()
                .nome("Mario")
                .cognome("Rossi")
                .email("mario@test.it")
                .ruolo(Ruolo.TUTOR)
                .build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("aggiorna | dati aggiornamento validi | restituisce 200 OK")
    void testAggiorna_DatiAggiornamentoValidi_Restituisce200Ok() {
        when(utenteService.aggiorna(any(), any())).thenReturn(new UtenteResponse());

        var response = utenteController.aggiorna(
                1L,
                UtenteRequest.builder()
                        .nome("N")
                        .cognome("C")
                        .email("n@test.it")
                        .ruolo(Ruolo.TUTOR)
                        .build());

        assertEquals(HttpStatus.OK, response.getStatusCode());
    }

    @Test
    @DisplayName("elimina | utente esistente | restituisce 204 No Content")
    void testElimina_UtenteEsistente_Restituisce204NoContent() {
        doNothing().when(utenteService).elimina(1L);

        ResponseEntity<Void> response = utenteController.elimina(1L);

        assertEquals(HttpStatus.NO_CONTENT, response.getStatusCode());
        verify(utenteService).elimina(1L);
    }

    @Test
    @DisplayName("importa | file con errori di riga | restituisce 422 Unprocessable Entity")
    void testImporta_FileConErroriDiRiga_Restituisce422UnprocessableEntity() {
        ImportResultResponse result = ImportResultResponse.builder()
                .totaleRighe(5)
                .importati(3)
                .errori(List.of(
                        new ImportResultResponse.ImportErrorDetail(2, "cf", "CF mancante"),
                        new ImportResultResponse.ImportErrorDetail(4, "email", "Email duplicata")))
                .build();
        when(importazioneService.importa(any(), any())).thenReturn(result);

        ResponseEntity<ImportResultResponse> response = utenteController.importa(
                new MockMultipartFile("file", "utenti.xlsx", "application/vnd.ms-excel", new byte[]{1}),
                1L);

        assertEquals(HttpStatus.UNPROCESSABLE_ENTITY, response.getStatusCode());
        assertEquals(2, response.getBody().getErrori().size());
    }

    @Test
    @DisplayName("importa | file senza errori | restituisce 200 OK")
    void testImporta_FileSenzaErrori_Restituisce200Ok() {
        ImportResultResponse result = ImportResultResponse.builder()
                .totaleRighe(3)
                .importati(3)
                .errori(List.of())
                .build();
        when(importazioneService.importa(any(), any())).thenReturn(result);

        ResponseEntity<ImportResultResponse> response = utenteController.importa(
                new MockMultipartFile("file", "utenti.xlsx", "application/vnd.ms-excel", new byte[]{1}),
                1L);

        assertEquals(HttpStatus.OK, response.getStatusCode());
    }

    @Test
    @DisplayName("downloadCredenziali | file credenziali presente | restituisce 200 OK con file testuale")
    void testDownloadCredenziali_FileCredenzialiPresente_Restituisce200OkConFileTesto() throws Exception {
        Path tempDir = Files.createTempDirectory("credenziali-test");
        Files.writeString(tempDir.resolve("1_credenziali.txt"), "contenuto");
        ReflectionTestUtils.setField(utenteController, "credentialsDir", tempDir.toString());

        ResponseEntity<Resource> response = utenteController.downloadCredenziali(1L);

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertEquals("text/plain", response.getHeaders().getContentType().toString());
        assertTrue(response.getHeaders().getFirst("Content-Disposition").contains("1_credenziali.txt"));
    }

    @Test
    @DisplayName("downloadImportZip | jobId valido e file presente | restituisce 200 OK con ZIP")
    void testDownloadImportZip_JobIdValidoEFilePresente_Restituisce200OkConZip() throws Exception {
        Path tempDir = Files.createTempDirectory("zip-credenziali-test");
        Files.write(tempDir.resolve("import-job-1.zip"), new byte[]{1, 2, 3});
        ReflectionTestUtils.setField(utenteController, "credentialsDir", tempDir.toString());

        ResponseEntity<Resource> response = utenteController.downloadImportZip("job-1");

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertEquals("application/octet-stream", response.getHeaders().getContentType().toString());
        assertTrue(response.getHeaders().getFirst("Content-Disposition").contains("import-job-1.zip"));
    }

    @Test
    @DisplayName("downloadImportZip | jobId con path traversal | lancia ResourceNotFoundException")
    void testDownloadImportZip_JobIdConPathTraversal_LanciaResourceNotFoundException() {
        assertThrows(ResourceNotFoundException.class,
                () -> utenteController.downloadImportZip("../evil"));
    }

    @Test
    @DisplayName("downloadImportZip | file non presente | lancia ResourceNotFoundException")
    void testDownloadImportZip_FileNonPresente_LanciaResourceNotFoundException() throws Exception {
        Path tempDir = Files.createTempDirectory("zip-credenziali-vuoto");
        ReflectionTestUtils.setField(utenteController, "credentialsDir", tempDir.toString());

        assertThrows(ResourceNotFoundException.class,
                () -> utenteController.downloadImportZip("job-404"));
    }
}
