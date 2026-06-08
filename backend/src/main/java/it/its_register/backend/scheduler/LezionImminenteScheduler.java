package it.its_register.backend.scheduler;

import it.its_register.backend.service.definition.NotificaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * Scheduler che notifica studenti e docenti per le lezioni che inizieranno
 * entro un'ora. Gira ogni ora.
 * <p>
 * L'anti-duplicato si basa sul flag {@code notificaInviata} sull'entity
 * {@link it.its_register.backend.model.Lezione}: una volta inviata, la
 * notifica non viene ripetuta nemmeno se lo scheduler riparte.
 * La logica di business vive interamente in {@link NotificaService}.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class LezionImminenteScheduler {

    private final NotificaService notificaService;

    /**
     * Ogni ora cerca le lezioni che inizieranno entro 60 minuti
     * e che non hanno ancora ricevuto la notifica.
     */
    @Scheduled(cron = "${app.scheduler.lezione-imminente.cron:0 0 * * * *}")
    @Async("asyncExecutor")
    public void notificaLezioniImminenti() {
        log.info("Scheduler LezionImminente avviato");
        int inviate = notificaService.notificaLezioniImminenti();
        log.info("Scheduler LezionImminente completato: {} notifiche inviate", inviate);
    }
}
