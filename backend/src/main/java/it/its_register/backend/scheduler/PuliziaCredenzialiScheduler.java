package it.its_register.backend.scheduler;

import it.its_register.backend.model.JobLog;
import it.its_register.backend.model.TipoJobLog;
import it.its_register.backend.repository.JobLogRepository;
import it.its_register.backend.service.definition.CredenzialiService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;

/**
 * Scheduler che ogni notte alle 02:00 elimina i file credenziali (.txt/.zip)
 * scaduti, ovvero creati da più di 24 ore.
 * <p>
 * Anti-duplicato via {@link JobLog} con tipo {@code PULIZIA_CREDENZIALI}:
 * se lo scheduler riparte più volte nella stessa giornata, la pulizia avviene
 * una sola volta.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class PuliziaCredenzialiScheduler {

    private final CredenzialiService credenzialiService;
    private final JobLogRepository   jobLogRepository;

    /**
     * Ogni giorno alle 02:00 elimina i file credenziali scaduti.
     */
    @Scheduled(cron = "${app.scheduler.pulizia-credenziali.cron:0 0 2 * * *}")
    @Async("asyncExecutor")
    @Transactional
    public void pulisciCredenzialiScadute() {
        LocalDate oggi = LocalDate.now();

        if (jobLogRepository.existsByTipoJobAndDataEsecuzione(TipoJobLog.PULIZIA_CREDENZIALI, oggi)) {
            log.debug("Job PULIZIA_CREDENZIALI già eseguito oggi, skip");
            return;
        }

        log.info("Scheduler PuliziaCredenziali avviato");
        int eliminati = credenzialiService.pulisciScaduti();

        // Registra l'esecuzione per evitare duplicati
        jobLogRepository.save(JobLog.builder()
                .tipoJob(TipoJobLog.PULIZIA_CREDENZIALI)
                .dataEsecuzione(oggi)
                .build());

        log.info("Scheduler PuliziaCredenziali completato: {} file eliminati", eliminati);
    }
}
