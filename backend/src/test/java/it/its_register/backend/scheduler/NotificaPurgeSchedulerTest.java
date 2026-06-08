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
 * Test unitari per {@link NotificaPurgeScheduler}.
 * <p>
 * Verifica che il TTL configurato via {@code @Value} venga correttamente
 * propagato a {@link NotificaService#purificaNotificheVecchie(int)}.
 * </p>
 */
@ExtendWith(MockitoExtension.class)
class NotificaPurgeSchedulerTest {

    @Mock private NotificaService notificaService;

    @InjectMocks
    private NotificaPurgeScheduler scheduler;

    @Test
    @DisplayName("purificaNotifiche | TTL default 90 giorni | delega al service con 90")
    void testPurificaNotifiche_TtlDefault90Giorni_DelegaAlServiceCon90() {
        // setup — simula il valore @Value di default
        ReflectionTestUtils.setField(scheduler, "purgeTtlDays", 90);

        // call
        scheduler.purificaNotifiche();

        // assert — il service riceve esattamente il TTL configurato
        verify(notificaService).purificaNotificheVecchie(90);
    }

    @Test
    @DisplayName("purificaNotifiche | TTL personalizzato 30 giorni | delega al service con 30")
    void testPurificaNotifiche_TtlPersonalizzato30Giorni_DelegaAlServiceCon30() {
        // setup — simula override via property
        ReflectionTestUtils.setField(scheduler, "purgeTtlDays", 30);

        // call
        scheduler.purificaNotifiche();

        // assert
        verify(notificaService).purificaNotificheVecchie(30);
    }
}
