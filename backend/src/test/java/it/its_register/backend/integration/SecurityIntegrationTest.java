package it.its_register.backend.integration;

import it.its_register.backend.security.SecurityExpressionComponent;
import it.its_register.backend.security.testsupport.WithMockJwtUser;
import it.its_register.backend.service.definition.DocumentoService;
import it.its_register.backend.service.definition.LezioneService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.springframework.http.MediaType;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

import java.nio.file.Files;
import java.nio.file.Path;

import static org.mockito.Mockito.doReturn;
import static org.mockito.Mockito.reset;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per la sicurezza — verifica che ogni endpoint rispetti
 * il @PreAuthorize configurato.
 */
class SecurityIntegrationTest extends BaseIntegrationTest {

    @TempDir
    Path tempDir;

    @MockitoBean
    private SecurityExpressionComponent sec;

    @MockitoBean
    private DocumentoService documentoService;

    @MockitoBean
    private LezioneService lezioneService;

    @BeforeEach
    void resetMocks() {
        reset(sec, documentoService, lezioneService);
    }

    @Test
    @DisplayName("GET /api/users | senza auth riceve 401")
    void testListaUtenti_SenzaAuth_Risponde401() throws Exception {
        mockMvc.perform(get("/api/users"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("GET /api/users | tutor autorizzato riceve 200 (TUTOR ha accesso in sola lettura)")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testListaUtenti_TutorAutorizzato_Risponde200() throws Exception {
        mockMvc.perform(get("/api/users"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("GET /api/users | admin autorizzato riceve 200")
    @WithMockJwtUser(id = 1L, username = "admin_test", roles = {"ADMIN"})
    void testListaUtenti_AdminAutorizzato_Risponde200() throws Exception {
        mockMvc.perform(get("/api/users"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("POST /api/exports | studente non autorizzato riceve 403")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testAvviaExport_StudenteNonAutorizzato_Risponde403() throws Exception {
        mockMvc.perform(post("/api/exports")
                        .contentType(org.springframework.http.MediaType.APPLICATION_JSON)
                        .content("{\"tipo\":\"CALENDARIO\",\"edizioneId\":1}"))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("PATCH /api/diario-bordo/{id}/valida | studente non può validare (403)")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testValidaDiario_StudenteNonAutorizzato_Risponde403() throws Exception {
        mockMvc.perform(patch("/api/diario-bordo/1/valida")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("GET /api/lezioni?edizioneId=... | DOCENTE fuori superficie riceve 403")
    @WithMockJwtUser(id = 15L, username = "docente_test", roles = {"DOCENTE"})
    void testLezioniPerEdizione_Docente_Risponde403() throws Exception {
        mockMvc.perform(get("/api/lezioni").param("edizioneId", "99"))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("POST /api/moduli/{id}/doc-chiusura | DOCENTE fuori scope riceve 403")
    @WithMockJwtUser(id = 15L, username = "docente_test", roles = {"DOCENTE"})
    void testDocChiusura_DocenteFuoriScope_Risponde403() throws Exception {
        doReturn(false).when(sec).isDocenteOfModuloInEdizione(5L, 99L);

        mockMvc.perform(post("/api/moduli/5/doc-chiusura")
                        .param("tipo", "DICHIARAZIONE")
                        .param("edizioneId", "99"))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("GET /api/documenti/{id}/download | DOCENTE fuori scope riceve 403")
    @WithMockJwtUser(id = 15L, username = "docente_test", roles = {"DOCENTE"})
    void testDownloadDocumento_DocenteFuoriScope_Risponde403() throws Exception {
        doReturn(false).when(sec).canAccessDocumento(7L);

        mockMvc.perform(get("/api/documenti/7/download"))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("GET /api/documenti/{id}/download | DOCENTE in scope riceve 200")
    @WithMockJwtUser(id = 15L, username = "docente_test", roles = {"DOCENTE"})
    void testDownloadDocumento_DocenteInScope_Risponde200() throws Exception {
        // Crea un file temporaneo reale per il test di download
        Path docFile = tempDir.resolve("documento-test.pdf");
        Files.writeString(docFile, "pdf content");

        doReturn(true).when(sec).canAccessDocumento(8L);
        doReturn(docFile.toString()).when(documentoService).download(8L);

        mockMvc.perform(get("/api/documenti/8/download"))
                .andExpect(status().isOk());
    }
}
