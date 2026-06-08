package it.its_register.backend.integration;

import it.its_register.backend.security.testsupport.WithMockJwtUser;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per il flusso export asincrono.
 * Verifica: avvio job da ADMIN (202 con jobId), lettura stato via REST (200), accesso studente (403).
 * Il canale principale di completamento è la notifica push STOMP; GET /status è il fallback.
 */
class ExportFlowIntegrationTest extends BaseIntegrationTest {

    @Test
    @DisplayName("POST /api/exports - admin avvia export | 202 con jobId")
    @WithMockJwtUser(id = 1L, username = "admin_test", roles = {"ADMIN"})
    void testAvviaExport_AdminAutorizzato_Risponde202ConJobId() throws Exception {
        String body = """
                {"tipo": "CALENDARIO", "edizioneId": 1}
                """;

        mockMvc.perform(post("/api/exports")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isAccepted())
                .andExpect(jsonPath("$.stato").value("PENDING"))
                .andExpect(jsonPath("$.jobId").isNotEmpty());
    }

    @Test
    @DisplayName("GET /api/exports/{jobId}/status - stato job recuperato | 200")
    @WithMockJwtUser(id = 1L, username = "admin_test", roles = {"ADMIN"})
    void testStatoExport_JobEsistente_Risponde200() throws Exception {
        String createBody = "{\"tipo\":\"CALENDARIO\",\"edizioneId\":1}";
        String response = mockMvc.perform(post("/api/exports")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(createBody))
                .andExpect(status().isAccepted())
                .andReturn().getResponse().getContentAsString();

        String jobId = objectMapper.readTree(response).get("jobId").asText();

        mockMvc.perform(get("/api/exports/" + jobId + "/status"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.jobId").value(jobId));
    }

    @Test
    @DisplayName("POST /api/exports - studente non autorizzato | 403")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testAvviaExport_StudenteNonAutorizzato_Risponde403() throws Exception {
        mockMvc.perform(post("/api/exports")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"tipo\":\"CALENDARIO\",\"edizioneId\":1}"))
                .andExpect(status().isForbidden());
    }
}
