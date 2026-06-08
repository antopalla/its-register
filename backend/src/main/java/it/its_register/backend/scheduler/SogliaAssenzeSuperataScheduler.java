package it.its_register.backend.scheduler;

import it.its_register.backend.service.definition.NotificaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * Scheduler che ogni mattina alle 07:00 ricalcola le ore di assenza per tutti
 * gli studenti attivi e invia la notifica a chi ha superato la soglia configurata.
 * <p>
 * Lavora in sinergia con il listener {@code onAssenzaRegistrata} (real-time):
 * quest'ultimo intercetta la soglia al momento della firma della lezione,
 * lo scheduler garantisce che nessuno venga perso anche in caso di restart
 * o di assenze caricate in batch.
 * Anti-duplicato via {@link it.its_register.backend.model.JobLog}
 * con tipo {@code SOGLIA_ASSENZE_SUPERATA}.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class SogliaAssenzeSuperataScheduler {

    private final NotificaService notificaService;

    @Value("${app.assenze.soglia-ore:20}")
    private double sogliaOre;

    /**
     * Ogni giorno alle 07:00 ricalcola le soglie per tutti gli studenti attivi.
     */
    @Scheduled(cron = "${app.scheduler.soglia-assenze.cron:0 0 7 * * *}")
    @Async("asyncExecutor")
    public void verificaSogliaAssenze() {
        log.info("Scheduler SogliaAssenzeSuperata avviato (soglia={}h)", sogliaOre);
        int studentiOltreSoglia = notificaService.verificaSogliaAssenze(sogliaOre);
        log.info("Scheduler SogliaAssenzeSuperata completato: {} studenti oltre soglia", studentiOltreSoglia);
    }
}
