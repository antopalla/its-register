package it.its_register.backend.scheduler;

import it.its_register.backend.service.definition.NotificaService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import static org.mockito.Mockito.verify;

/**
 * Test unitari per {@link SogliaAssenzeSuperataScheduler}.
 * <p>
 * Verifica che la soglia ore configurata via {@code @Value} venga correttamente
 * propagata a {@link NotificaService#verificaSogliaAssenze(double)}.
 * </p>
 */
@ExtendWith(MockitoExtension.class)
class SogliaAssenzeSuperataSchedulerTest {

    @Mock private NotificaService notificaService;

    @InjectMocks
    private SogliaAssenzeSuperataScheduler scheduler;

    @Test
    @DisplayName("verificaSogliaAssenze | soglia default 20 ore | delega al service con 20.0")
    void testVerificaSogliaAssenze_SogliaDefault20Ore_DelegaAlServiceCon20() {
        // setup — simula il valore @Value di default
        ReflectionTestUtils.setField(scheduler, "sogliaOre", 20.0);

        // call
        scheduler.verificaSogliaAssenze();

        // assert — il service riceve esattamente la soglia configurata
        verify(notificaService).verificaSogliaAssenze(20.0);
    }

    @Test
    @DisplayName("verificaSogliaAssenze | soglia personalizzata 30 ore | delega al service con 30.0")
    void testVerificaSogliaAssenze_SogliaPersonalizzata30Ore_DelegaAlServiceCon30() {
        // setup — simula override via property
        ReflectionTestUtils.setField(scheduler, "sogliaOre", 30.0);

        // call
        scheduler.verificaSogliaAssenze();

        // assert
        verify(notificaService).verificaSogliaAssenze(30.0);
    }
}
