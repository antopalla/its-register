package it.its_register.backend.integration;

import it.its_register.backend.security.testsupport.WithMockJwtUser;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per il ciclo di vita della lezione.
 */
class LezioneFlowIntegrationTest extends BaseIntegrationTest {

    @Test
    @DisplayName("POST /api/lezioni | tutor crea lezione PIANIFICATA")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testCreaLezione_TutorAutorizzato_Risponde201() throws Exception {
        String body = """
                {
                    "moduloId": 1,
                    "edizioneId": 1,
                    "data": "2024-04-01",
                    "orarioInizio": "09:00",
                    "orarioFine": "11:00",
                    "argomento": "Introduzione Java"
                }
                """;

        mockMvc.perform(post("/api/lezioni")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.stato").value("PIANIFICATA"))
                .andExpect(jsonPath("$.argomento").value("Introduzione Java"));
    }

    @Test
    @DisplayName("POST /api/lezioni | studente non autorizzato riceve 403")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testCreaLezione_StudenteNonAutorizzato_Risponde403() throws Exception {
        mockMvc.perform(post("/api/lezioni")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"moduloId\":1,\"edizioneId\":1,\"data\":\"2024-04-01\"," +
                                 "\"orarioInizio\":\"09:00\",\"orarioFine\":\"11:00\"," +
                                 "\"argomento\":\"Test\"}"))
                .andExpect(status().isForbidden());
    }
}
