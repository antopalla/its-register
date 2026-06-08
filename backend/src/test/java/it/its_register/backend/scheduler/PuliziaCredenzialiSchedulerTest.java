package it.its_register.backend.scheduler;

import it.its_register.backend.model.JobLog;
import it.its_register.backend.model.TipoJobLog;
import it.its_register.backend.repository.JobLogRepository;
import it.its_register.backend.service.definition.CredenzialiService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

/**
 * Test unitari per {@link PuliziaCredenzialiScheduler}.
 * <p>
 * Verifica i due branch del metodo {@code pulisciCredenzialiScadute}:
 * esecuzione normale (JobLog assente) e skip (JobLog già presente per oggi).
 * </p>
 */
@ExtendWith(MockitoExtension.class)
class PuliziaCredenzialiSchedulerTest {

    @Mock private CredenzialiService credenzialiService;
    @Mock private JobLogRepository   jobLogRepository;

    @InjectMocks
    private PuliziaCredenzialiScheduler scheduler;

    @Test
    @DisplayName("pulisciCredenzialiScadute | JobLog assente | esegue pulizia e registra il log")
    void testPulisciCredenzialiScadute_JobLogAssente_EseguiERegistraLog() {
        // setup — nessun JobLog per oggi
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(
                eq(TipoJobLog.PULIZIA_CREDENZIALI), any(LocalDate.class)))
                .thenReturn(false);
        when(credenzialiService.pulisciScaduti()).thenReturn(3);

        // call
        scheduler.pulisciCredenzialiScadute();

        // assert — pulizia invocata
        verify(credenzialiService).pulisciScaduti();

        // assert — JobLog salvato con tipo corretto e data odierna
        ArgumentCaptor<JobLog> captor = ArgumentCaptor.forClass(JobLog.class);
        verify(jobLogRepository).save(captor.capture());
        JobLog salvato = captor.getValue();
        assertEquals(TipoJobLog.PULIZIA_CREDENZIALI, salvato.getTipoJob());
        assertEquals(LocalDate.now(), salvato.getDataEsecuzione());
    }

    @Test
    @DisplayName("pulisciCredenzialiScadute | JobLog presente per oggi | salta l'esecuzione")
    void testPulisciCredenzialiScadute_JobLogPresentePerOggi_SaltaEsecuzione() {
        // setup — JobLog già presente per oggi
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(
                eq(TipoJobLog.PULIZIA_CREDENZIALI), any(LocalDate.class)))
                .thenReturn(true);

        // call
        scheduler.pulisciCredenzialiScadute();

        // assert — nessuna pulizia, nessun salvataggio
        verify(credenzialiService, never()).pulisciScaduti();
        verify(jobLogRepository, never()).save(any());
    }
}
