package it.its_register.backend.integration;

import it.its_register.backend.dto.request.LoginRequest;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Test di integrazione per il flusso di autenticazione JWT.
 */
class AuthFlowIntegrationTest extends BaseIntegrationTest {

    @Test
    @DisplayName("POST /api/auth/login | credenziali corrette restituisce token")
    void testLogin_CredenzialCorrette_RestituitoToken() throws Exception {
        mockMvc.perform(post("/api/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new LoginRequest("admin_test", "Password1!"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.accessToken").isNotEmpty())
                .andExpect(jsonPath("$.refreshToken").isNotEmpty())
                .andExpect(jsonPath("$.mustChangePassword").value(false));
    }

    @Test
    @DisplayName("POST /api/auth/login | credenziali errate restituisce 401")
    void testLogin_CredenzialErrate_Risponde401() throws Exception {
        mockMvc.perform(post("/api/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new LoginRequest("admin_test", "WrongPassword!"))))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("POST /api/auth/login | utente primo accesso | flag passwordDaModificare a true")
    void testLogin_PrimoAccesso_PasswordDaModificareTrue() throws Exception {
        mockMvc.perform(post("/api/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                new LoginRequest("primo_accesso", "Password1!"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.mustChangePassword").value(true));
    }

    @Test
    @DisplayName("POST /api/auth/password-dimenticata | sempre 200 anche con username inesistente")
    void testPasswordDimenticata_UsernameInesistente_Risponde200() throws Exception {
        mockMvc.perform(post("/api/auth/password-dimenticata")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"username\":\"utente_inesistente\"}"))
                .andExpect(status().isOk());
    }
}
