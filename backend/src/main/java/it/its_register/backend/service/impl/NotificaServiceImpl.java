package it.its_register.backend.service.impl;

import it.its_register.backend.dto.response.NotificaResponse;
import it.its_register.backend.event.SogliaAssenzeSuperataEvent;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.NotificaMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.NotificaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

/**
 * Implementazione di {@link NotificaService} per le notifiche in-app e i job degli scheduler.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class NotificaServiceImpl implements NotificaService {

    private final NotificaRepository   notificaRepository;
    private final LezioneRepository    lezioneRepository;
    private final StageRepository      stageRepository;
    private final AssenzaRepository    assenzaRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final JobLogRepository     jobLogRepository;
    private final CurrentUserService   currentUserService;
    private final NotificaMapper       notificaMapper;
    private final SimpMessagingTemplate messagingTemplate;
    private final ApplicationEventPublisher eventPublisher;

    /**
     * {@inheritDoc}
     */
    @Override
    public Page<NotificaResponse> ottieniMie(Pageable pageable) {
        Long userId = currentUserService.getCurrentUserId();
        return notificaRepository
                .findByDestinatarioIdOrderByDataCreazioneDesc(userId, pageable)
                .map(notificaMapper::toDto);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public NotificaResponse segnaLetta(Long notificaId) {
        Notifica notifica = notificaRepository.findById(notificaId)
                .orElseThrow(() -> new ResourceNotFoundException("Notifica", notificaId));
        notifica.segnaLetta();
        notificaRepository.save(notifica);
        return notificaMapper.toDto(notifica);
    }

    /**
     * {@inheritDoc}
     * Usa flag notificaInviata su Lezione come anti-duplicato.
     */
    @Override
    @Transactional
    public int notificaLezioniImminenti() {
        LocalDate oggi = LocalDate.now();
        LocalTime oraInizio = LocalTime.now();
        LocalTime oraFine   = oraInizio.plusHours(1);

        List<Lezione> lezioniImminenti = lezioneRepository
                .findLezioniImminenti(oggi, oraInizio, oraFine);

        for (Lezione lezione : lezioniImminenti) {
            // Notifica gli studenti iscritti all'edizione
            iscrizioneRepository.findByEdizioneId(lezione.getEdizione().getId())
                    .stream()
                    .filter(i -> i.getStato() == StatoIscrizione.ATTIVA)
                    .forEach(i -> inviaNotifica(i.getStudente(),
                            TipoNotifica.LEZIONE_IMMINENTE,
                            "Lezione tra meno di un'ora",
                            lezione.getArgomento() + " — ore " + lezione.getOrarioInizio()));

            // Segna come notificata per evitare invii doppi
            lezione.setNotificaInviata(true);
            lezioneRepository.save(lezione);
        }

        log.info("Notifiche LEZIONE_IMMINENTE inviate: {}", lezioniImminenti.size());
        return lezioniImminenti.size();
    }

    /**
     * {@inheritDoc}
     * Anti-duplicato via JobLog per DIARIO_DA_COMPILARE.
     */
    @Override
    @Transactional
    public int notificaStudentiSenzaDiarioOggi() {
        LocalDate oggi = LocalDate.now();

        if (jobLogRepository.existsByTipoJobAndDataEsecuzione(TipoJobLog.DIARIO_DA_COMPILARE, oggi)) {
            log.debug("Job DIARIO_DA_COMPILARE già eseguito oggi, skip");
            return 0;
        }

        List<Studente> daNotificare = stageRepository.findStudentiAttiviSenzaDiarioInData(oggi);
        daNotificare.forEach(studente -> inviaNotifica(studente,
                TipoNotifica.DIARIO_DA_COMPILARE,
                "Compila il diario di bordo",
                "Non hai ancora inserito la voce del diario per oggi."));

        registraJobLog(TipoJobLog.DIARIO_DA_COMPILARE, oggi);
        log.info("Notifiche DIARIO_DA_COMPILARE inviate: {}", daNotificare.size());
        return daNotificare.size();
    }

    /**
     * {@inheritDoc}
     * Anti-duplicato via JobLog per SOGLIA_ASSENZE_SUPERATA.
     */
    @Override
    @Transactional
    public int verificaSogliaAssenze(double sogliaOre) {
        LocalDate oggi = LocalDate.now();

        if (jobLogRepository.existsByTipoJobAndDataEsecuzione(TipoJobLog.SOGLIA_ASSENZE_SUPERATA, oggi)) {
            log.debug("Job SOGLIA_ASSENZE_SUPERATA già eseguito oggi, skip");
            return 0;
        }

        // Per ogni edizione attiva, trova gli studenti oltre soglia
        int notificate = 0;
        List<IscrizioneEdizione> iscrizioni = iscrizioneRepository.findByStato(StatoIscrizione.ATTIVA);

        for (IscrizioneEdizione iscrizione : iscrizioni) {
            List<Object[]> risultati = assenzaRepository.findStudentiOltreSoglia(
                    iscrizione.getEdizione().getId(), sogliaOre);

            for (Object[] riga : risultati) {
                Studente studente    = (Studente) riga[0];
                double   oreAssenza  = ((Number) riga[1]).doubleValue();

                // Pubblica l'evento — il listener crea le notifiche per studente e tutor
                eventPublisher.publishEvent(new SogliaAssenzeSuperataEvent(
                        this, studente, iscrizione.getEdizione(), oreAssenza));
                notificate++;
            }
        }

        registraJobLog(TipoJobLog.SOGLIA_ASSENZE_SUPERATA, oggi);
        log.info("Check soglia assenze completato: {} studenti oltre soglia", notificate);
        return notificate;
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void purificaNotificheVecchie(int giorniRitenzione) {
        LocalDateTime cutoff = LocalDateTime.now().minusDays(giorniRitenzione);
        notificaRepository.deleteByLettoTrueAndDataCreazioneBefore(cutoff);
        log.info("Pulizia notifiche: eliminate notifiche lette precedenti a {}", cutoff);
    }

    private void inviaNotifica(Utente destinatario, TipoNotifica tipo, String titolo, String corpo) {
        Notifica n = Notifica.builder()
                .destinatario(destinatario)
                .tipo(tipo)
                .titolo(titolo)
                .corpo(corpo)
                .priorita(Priorita.NORMALE)
                .build();
        notificaRepository.save(n);
        // Push WebSocket se il client è connesso
        messagingTemplate.convertAndSendToUser(destinatario.getUsername(), "/queue/notifiche",
                notificaMapper.toDto(n));
    }

    private void registraJobLog(TipoJobLog tipo, LocalDate data) {
        JobLog log = JobLog.builder()
                .tipoJob(tipo)
                .dataEsecuzione(data)
                .build();
        jobLogRepository.save(log);
    }
}
