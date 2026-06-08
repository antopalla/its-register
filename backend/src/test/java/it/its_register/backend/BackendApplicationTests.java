package it.its_register.backend;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

/**
 * Verifica che il contesto Spring si carichi correttamente con tutti i bean.
 * Estende BaseSpringBootTest che fornisce il container PostgreSQL via @ServiceConnection.
 */
class BackendApplicationTests extends BaseSpringBootTest {

    @Test
    @DisplayName("caricamento contesto | tutti i bean configurati | nessuna eccezione")
    void testContextLoads_BeanConfigurati_NessunaEccezione() {
        // se il contesto Spring si carica senza eccezioni il test passa
    }
}
