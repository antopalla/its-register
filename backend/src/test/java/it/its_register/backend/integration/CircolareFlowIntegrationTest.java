package it.its_register.backend.integration;

import it.its_register.backend.security.testsupport.WithMockJwtUser;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per il ciclo di vita delle circolari.
 * Verifica autorizzazione TUTOR/ADMIN e rifiuto STUDENTE su POST /api/circolari.
 */
class CircolareFlowIntegrationTest extends BaseIntegrationTest {

    @Test
    @DisplayName("POST /api/circolari - tutor pubblica circolare TUTTI | 201")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testPubblicaCircolare_TutorAutorizzato_Risponde201() throws Exception {
        String body = """
                {
                    "titolo": "Avviso Test",
                    "corpo": "Corpo della circolare",
                    "priorita": "NORMALE",
                    "destinatari": [{"tipo": "TUTTI"}]
                }
                """;

        mockMvc.perform(post("/api/circolari")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.titolo").value("Avviso Test"));
    }

    @Test
    @DisplayName("POST /api/circolari - studente non autorizzato | 403")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testPubblicaCircolare_StudenteNonAutorizzato_Risponde403() throws Exception {
        mockMvc.perform(post("/api/circolari")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"titolo\":\"T\",\"corpo\":\"C\",\"priorita\":\"NORMALE\"," +
                                 "\"destinatari\":[{\"tipo\":\"TUTTI\"}]}"))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("GET /api/circolari - tutor ottiene lista circolari | 200")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testGetCircolari_TutorAutorizzato_Risponde200() throws Exception {
        mockMvc.perform(get("/api/circolari"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").isNumber());
    }
}
