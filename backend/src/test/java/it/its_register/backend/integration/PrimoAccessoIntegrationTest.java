package it.its_register.backend.integration;

import it.its_register.backend.security.testsupport.WithMockJwtUser;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per il flusso di primo accesso (cambio password obbligatorio).
 */
class PrimoAccessoIntegrationTest extends BaseIntegrationTest {

    @Test
    @DisplayName("POST /api/auth/primo-accesso | utente con flag=true cambia password con successo")
    @WithMockJwtUser(id = 6L, username = "primo_accesso", roles = {"STUDENTE"})
    void testPrimoAccesso_PasswordValida_Risponde200() throws Exception {
        mockMvc.perform(post("/api/auth/primo-accesso")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"nuovaPassword\":\"NewSecure1!\",\"confermaPassword\":\"NewSecure1!\"}"))
                .andExpect(status().isOk());
    }

    @Test
    @DisplayName("POST /api/auth/primo-accesso | password non coincidono restituisce 400")
    @WithMockJwtUser(id = 6L, username = "primo_accesso", roles = {"STUDENTE"})
    void testPrimoAccesso_PasswordNonCoincidono_Risponde400() throws Exception {
        mockMvc.perform(post("/api/auth/primo-accesso")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"nuovaPassword\":\"NewPass1!\",\"confermaPassword\":\"Diversa1!\"}"))
                .andExpect(status().isBadRequest());
    }
}
