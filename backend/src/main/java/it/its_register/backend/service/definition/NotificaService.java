package it.its_register.backend.service.definition;

import it.its_register.backend.dto.response.NotificaResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

/**
 * Servizio per le notifiche in-app e i job degli scheduler.
 */
public interface NotificaService {

    /**
     * Restituisce le notifiche dell'utente autenticato, ordinate per dataCreazione DESC.
     *
     * @param pageable parametri di paginazione (default: size=20, sort=dataCreazione DESC)
     * @return pagina di notifiche
     */
    Page<NotificaResponse> ottieniMie(Pageable pageable);

    /**
     * Segna una notifica come letta (aggiorna il flag {@code letto=true}).
     *
     * @param notificaId l'ID della notifica
     * @return il DTO della notifica aggiornata
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la notifica non esiste
     */
    NotificaResponse segnaLetta(Long notificaId);

    /**
     * Notifica gli studenti con lezione imminente entro 1 ora.
     * Usato dallo scheduler LezionImminenteScheduler.
     * Anti-duplicato via flag notificaInviata su Lezione.
     */
    int notificaLezioniImminenti();

    /**
     * Notifica gli studenti in stage attivo che non hanno compilato il diario oggi.
     * Usato dallo scheduler DiarioDaCompilareScheduler.
     * Anti-duplicato via JobLog.
     */
    int notificaStudentiSenzaDiarioOggi();

    /**
     * Ricalcola le soglie assenze per tutti gli studenti attivi.
     * Usato dallo scheduler SogliaAssenzeSuperataScheduler.
     * Anti-duplicato via JobLog.
     *
     * @param sogliaOre soglia in ore oltre la quale scatta la notifica
     */
    int verificaSogliaAssenze(double sogliaOre);

    /**
     * Elimina le notifiche lette più vecchie di {@code giorniRitenzione} giorni.
     * Usata dallo scheduler notturno {@code NotificaPurgeScheduler}.
     *
     * @param giorniRitenzione numero di giorni di ritenzione (tipicamente 90)
     */
    void purificaNotificheVecchie(int giorniRitenzione);
}
