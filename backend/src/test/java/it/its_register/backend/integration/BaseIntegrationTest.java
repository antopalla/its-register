package it.its_register.backend.integration;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.annotation.Rollback;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.context.WebApplicationContext;
import org.testcontainers.containers.PostgreSQLContainer;

import static org.springframework.security.test.web.servlet.setup.SecurityMockMvcConfigurers.springSecurity;

/**
 * Classe base per tutti gli integration test con MockMvc.
 * <p>
 * Il container PostgreSQL è avviato una sola volta per JVM tramite static initializer.
 * Non usa @Container/@Testcontainers, che avrebbe fermato il container dopo ogni classe
 * di test invalidando la Spring context cache.
 * Ryuk gestisce lo shutdown al termine della JVM.
 * </p>
 * <p>
 * @DynamicPropertySource registra un URL stabile: tutti i sottoclassi condividono
 * lo stesso ApplicationContext (create-drop isolato per questo contesto).
 * </p>
 */
@SpringBootTest
@AutoConfigureMockMvc
@Transactional
@Rollback
public abstract class BaseIntegrationTest {

    /**
     * Container PostgreSQL singleton per i test MockMvc.
     * Static initializer = avviato una sola volta per JVM, mai fermato tra classi.
     */
    static final PostgreSQLContainer<?> POSTGRES;

    static {
        POSTGRES = new PostgreSQLContainer<>("postgres:16")
                .withDatabaseName("its_register_test")
                .withUsername("test")
                .withPassword("test");
        POSTGRES.start();
    }

    @DynamicPropertySource
    static void registerProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.datasource.url",      POSTGRES::getJdbcUrl);
        registry.add("spring.datasource.username", POSTGRES::getUsername);
        registry.add("spring.datasource.password", POSTGRES::getPassword);
    }

    @Autowired
    private WebApplicationContext wac;

    @Autowired
    protected ObjectMapper objectMapper;

    protected MockMvc mockMvc;

    /**
     * Ricrea MockMvc con springSecurity() prima di ogni test.
     * Necessario perché @WithMockJwtUser propaghi correttamente il SecurityContext
     * in Spring Security 7 con @SpringBootTest full context.
     */
    @BeforeEach
    void setUpMockMvc() {
        mockMvc = MockMvcBuilders
                .webAppContextSetup(wac)
                .apply(springSecurity())
                .build();
    }
}
