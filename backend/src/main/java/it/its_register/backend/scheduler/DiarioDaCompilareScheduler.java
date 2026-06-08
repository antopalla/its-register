package it.its_register.backend.scheduler;

import it.its_register.backend.service.definition.NotificaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * Scheduler che alle 20:00 notifica gli studenti in stage attivo che non
 * hanno ancora compilato il diario di bordo per il giorno corrente.
 * <p>
 * L'anti-duplicato si basa su un record in {@link it.its_register.backend.model.JobLog}
 * con tipo {@code DIARIO_DA_COMPILARE} e data odierna: se il record esiste, il job
 * è già stato eseguito oggi e il service lo salta silenziosamente.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class DiarioDaCompilareScheduler {

    private final NotificaService notificaService;

    /**
     * Ogni giorno alle 20:00 controlla gli studenti in stage senza voce diario.
     */
    @Scheduled(cron = "${app.scheduler.diario-da-compilare.cron:0 0 20 * * *}")
    @Async("asyncExecutor")
    public void notificaDiarioDaCompilare() {
        log.info("Scheduler DiarioDaCompilare avviato");
        int inviate = notificaService.notificaStudentiSenzaDiarioOggi();
        log.info("Scheduler DiarioDaCompilare completato: {} notifiche inviate", inviate);
    }
}
