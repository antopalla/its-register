package it.its_register.backend.scheduler;

import it.its_register.backend.service.definition.NotificaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

/**
 * Scheduler notturno per la pulizia delle notifiche lette vecchie.
 * <p>
 * Viene eseguito ogni notte (orario configurabile via {@code app.scheduler.notifica-purge.cron})
 * e delega al servizio la rimozione delle notifiche già lette più vecchie del TTL configurato
 * ({@code app.notification.purge-ttl-days}, default 90 giorni).
 * La logica di pulizia (cutoff, DELETE) è incapsulata in
 * {@link NotificaService#purificaNotificheVecchie(int)}.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class NotificaPurgeScheduler {

    private final NotificaService notificaService;

    @Value("${app.notification.purge-ttl-days:90}")
    private int purgeTtlDays;

    /**
     * Rimuove le notifiche lette più vecchie del TTL configurato.
     */
    @Scheduled(cron = "${app.scheduler.notifica-purge.cron:0 0 3 * * *}")
    @Async("asyncExecutor")
    public void purificaNotifiche() {
        log.info("Scheduler pulizia notifiche avviato (ttl={}gg)", purgeTtlDays);
        notificaService.purificaNotificheVecchie(purgeTtlDays);
        log.info("Scheduler pulizia notifiche completato");
    }
}
