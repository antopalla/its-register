package it.its_register.backend;

import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.annotation.Rollback;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.springframework.transaction.annotation.Transactional;
import org.testcontainers.containers.PostgreSQLContainer;

/**
 * Classe base per i test @SpringBootTest non-MockMvc (scheduler, concurrency).
 * <p>
 * Container PostgreSQL avviato una sola volta per JVM tramite static initializer.
 * Nessun @Testcontainers/@Container per evitare riavvii indesiderati del container
 * tra classi di test (CannotCreateTransaction).
 * </p>
 */
@SpringBootTest
@Transactional
@Rollback
public abstract class BaseSpringBootTest {

    /**
     * Container PostgreSQL singleton per i test non-MockMvc.
     * Separato da BaseIntegrationTest per evitare conflitti create-drop su stesso DB.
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
}
