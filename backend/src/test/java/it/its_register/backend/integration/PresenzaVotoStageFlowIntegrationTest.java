package it.its_register.backend.integration;

import it.its_register.backend.security.testsupport.WithMockJwtUser;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import java.time.LocalDate;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per i flussi di presenza/assenza, voti e stage.
 * <p>
 * ID fissi da test.sql (INSERT ordinato, sequenza auto):
 * admin_test=1, tutor_test=2, tutor_az_test=3, docente_test=4, studente_test=5.
 * azienda Test Srl=1.
 * </p>
 */
class PresenzaVotoStageFlowIntegrationTest extends BaseIntegrationTest {

    // ===== PRESENZE/ASSENZE =====

    @Test
    @DisplayName("GET /api/lezioni - tutor vede le lezioni dell'edizione | 200 (flusso presenze)")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testGetLezioniEdizione_TutorAutorizzato_Risponde200() throws Exception {
        mockMvc.perform(get("/api/lezioni").param("edizioneId", "1"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("PATCH /api/lezioni/{id}/avvia + firma con assenze | flusso presenze completo")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testFlussoPresenze_AvviaEFirmaConAssenze_Risponde200() throws Exception {
        // setup — crea nuova lezione PIANIFICATA
        String creaBody = """
                {
                    "moduloId": 1,
                    "edizioneId": 1,
                    "data": "%s",
                    "orarioInizio": "14:00",
                    "orarioFine": "16:00",
                    "argomento": "Flusso Presenza Test"
                }
                """.formatted(LocalDate.now().plusDays(2));

        String creaResp = mockMvc.perform(post("/api/lezioni")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(creaBody))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.stato").value("PIANIFICATA"))
                .andReturn().getResponse().getContentAsString();

        Long lezioneId = objectMapper.readTree(creaResp).get("id").asLong();

        // avvia la lezione
        mockMvc.perform(patch("/api/lezioni/" + lezioneId + "/avvia")
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.stato").value("IN_CORSO"));

        // firma con lista assenze vuota (tutti presenti)
        String firmaBody = """
                { "assenze": [] }
                """;
        mockMvc.perform(patch("/api/lezioni/" + lezioneId + "/firma")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(firmaBody))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.stato").value("COMPLETATA"));
    }

    @Test
    @DisplayName("GET /api/lezioni/{id}/assenze - studente non autorizzato | 403")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testGetAssenzeLezione_StudenteNonAutorizzato_Risponde403() throws Exception {
        mockMvc.perform(get("/api/lezioni/1/assenze"))
                .andExpect(status().isForbidden());
    }

    // ===== VOTI =====

    @Test
    @DisplayName("GET /api/voti/studente/5 - tutor vede voti dello studente | 200")
    @WithMockJwtUser(id = 2L, username = "tutor_test", roles = {"TUTOR"})
    void testGetVotiStudente_TutorAutorizzato_Risponde200() throws Exception {
        mockMvc.perform(get("/api/voti/studente/5"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("GET /api/voti/studente/5 - studente vede solo i propri voti (isCurrentUser=true) | 200")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testGetVotiStudente_StudenteVedeProprioId_Risponde200() throws Exception {
        mockMvc.perform(get("/api/voti/studente/5"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("GET /api/voti/studente/999 - studente non può vedere voti altrui | 403")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testGetVotiStudente_StudenteAlId_Risponde403() throws Exception {
        mockMvc.perform(get("/api/voti/studente/999"))
                .andExpect(status().isForbidden());
    }

    // ===== STAGE =====

    @Test
    @DisplayName("GET /api/stage - admin vede tutti gli stage | 200")
    @WithMockJwtUser(id = 1L, username = "admin_test", roles = {"ADMIN"})
    void testGetStage_AdminVedeTutti_Risponde200() throws Exception {
        mockMvc.perform(get("/api/stage"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("GET /api/stage - studente vede solo il proprio stage | 200")
    @WithMockJwtUser(id = 5L, username = "studente_test", roles = {"STUDENTE"})
    void testGetStage_StudenteVedeProprio_Risponde200() throws Exception {
        mockMvc.perform(get("/api/stage"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("POST /api/stage - studente anno 1 | 400 (requisito anno 2 non soddisfatto)")
    @WithMockJwtUser(id = 1L, username = "admin_test", roles = {"ADMIN"})
    void testCreaStage_StudenteAnno1_Risponde400() throws Exception {
        String body = """
                {
                    "studenteId": 5,
                    "aziendaId": 1,
                    "tutorAziendaleId": 3,
                    "dataInizio": "%s"
                }
                """.formatted(LocalDate.now().plusDays(30));

        mockMvc.perform(post("/api/stage")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isBadRequest()); // anno 1: ValidationException 400
    }
}
