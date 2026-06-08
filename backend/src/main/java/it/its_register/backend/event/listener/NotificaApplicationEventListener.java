package it.its_register.backend.event.listener;

import it.its_register.backend.event.*;
import it.its_register.backend.mapper.NotificaMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.transaction.event.TransactionalEventListener;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

/**
 * Listener asincrono per tutti gli eventi di dominio che generano notifiche in-app.
 * <p>
 * Ogni handler è annotato con {@code @Async} per non bloccare il thread del Service
 * che pubblica l'evento — la notifica viene creata in un thread separato del pool
 * {@code asyncExecutor}. Il push avviene via WebSocket se il client è connesso;
 * altrimenti la notifica rimane su DB e viene recuperata al prossimo avvio tramite
 * GET /api/notifiche.
 * </p>
 * <p>
 * La catena di eventi assenze funziona così:
 * {@code AssenzaRegistrataEvent} --> calcola monte ore --> se supera soglia -->
 * pubblica {@code SogliaAssenzeSuperataEvent} --> notifica studente + tutor.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class NotificaApplicationEventListener {

    private final NotificaRepository    notificaRepository;
    private final UtenteRepository      utenteRepository;
    private final AssenzaRepository     assenzaRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final JobLogRepository      jobLogRepository;
    private final NotificaMapper        notificaMapper;
    private final SimpMessagingTemplate messagingTemplate;
    private final ApplicationEventPublisher eventPublisher;

    @Value("${app.assenze.soglia-ore:20}")
    private double sogliaOre;

    // ===== CIRCOLARI =====

    /**
     * Alla pubblicazione di una circolare, crea una Notifica per ogni destinatario
     * già risolto dal CircolareService e la invia in push via WebSocket.
     */
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Async("asyncExecutor")
    public void onCircolarePublicata(CircolarePublicataEvent event) {
        log.debug("Evento CircolarePublicata ricevuto, {} destinatari", event.getDestinatari().size());

        event.getDestinatari().forEach(utente -> {
            Notifica n = Notifica.builder()
                    .destinatario(utente)
                    .tipo(TipoNotifica.NUOVA_CIRCOLARE)
                    .titolo(event.getCircolare().getTitolo())
                    .corpo(event.getCircolare().getCorpo())
                    .priorita(event.getCircolare().getPriorita())
                    .build();
            notificaRepository.save(n);
            push(utente.getUsername(), n);
        });
    }

    // ===== VOTI =====

    /**
     * Alla pubblicazione di un voto, notifica lo studente.
     */
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Async("asyncExecutor")
    public void onVotoPubblicato(VotoPubblicatoEvent event) {
        log.debug("Evento VotoPubblicato per studente id={}", event.getStudente().getId());

        Notifica n = Notifica.builder()
                .destinatario(event.getStudente())
                .tipo(TipoNotifica.VOTO_PUBBLICATO)
                .titolo("Nuovo voto pubblicato")
                .corpo("Il docente ha inserito un voto per il modulo " +
                       event.getVoto().getModulo().getNome() + ": " + event.getVoto().getValore())
                .priorita(Priorita.NORMALE)
                .build();
        notificaRepository.save(n);
        push(event.getStudente().getUsername(), n);
    }

    // ===== DIARIO DI BORDO =====

    /**
     * Alla validazione di una voce del diario, notifica lo studente.
     */
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Async("asyncExecutor")
    public void onDiarioBordoValidato(DiarioBordoValidatoEvent event) {
        DiarioBordo voce     = event.getDiarioBordo();
        Studente    studente = voce.getStage().getStudente();

        log.debug("Evento DiarioBordoValidato per studente id={}", studente.getId());

        Notifica n = Notifica.builder()
                .destinatario(studente)
                .tipo(TipoNotifica.DIARIO_VALIDATO)
                .titolo("Diario di bordo validato")
                .corpo("Il tuo tutor aziendale ha validato la voce del " + voce.getData())
                .priorita(Priorita.NORMALE)
                .build();
        notificaRepository.save(n);
        push(studente.getUsername(), n);
    }

    // ===== ASSENZE =====

    /**
     * Alla registrazione di un'assenza, notifica lo studente e controlla la soglia.
     * Se il monte ore supera la soglia configurata, pubblica SogliaAssenzeSuperataEvent.
     */
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Async("asyncExecutor")
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void onAssenzaRegistrata(AssenzaRegistrataEvent event) {
        Assenza  assenza  = event.getAssenza();
        Lezione  lezione  = event.getLezione();
        Studente studente = assenza.getStudente();

        log.debug("Evento AssenzaRegistrata per studente id={}", studente.getId());

        Notifica n = Notifica.builder()
                .destinatario(studente)
                .tipo(TipoNotifica.ASSENZA_REGISTRATA)
                .titolo("Assenza registrata")
                .corpo("È stata registrata un'assenza per la lezione del " + lezione.getData() +
                       " — " + lezione.getArgomento())
                .priorita(Priorita.NORMALE)
                .build();
        notificaRepository.save(n);
        push(studente.getUsername(), n);

        iscrizioneRepository.findByStudenteIdAndStato(studente.getId(), StatoIscrizione.ATTIVA)
                .ifPresent(iscrizione -> {
                    double oreAssenzaTotali = assenzaRepository
                            .calcolaOreTotaliStudente(studente.getId(), iscrizione.getEdizione().getId());

                    if (oreAssenzaTotali > sogliaOre) {
                        eventPublisher.publishEvent(new SogliaAssenzeSuperataEvent(
                                this, studente, iscrizione.getEdizione(), oreAssenzaTotali));
                    }
                });
    }

    // ===== SOGLIA ASSENZE =====

    /**
     * Quando uno studente supera la soglia assenze, notifica lo studente
     * e tutti i tutor dell'edizione.
     */
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Async("asyncExecutor")
    public void onSogliaAssenzeSuperata(SogliaAssenzeSuperataEvent event) {
        Studente studente = event.getStudente();
        LocalDate oggi = LocalDate.now();
        Long studenteId = studente.getId();

        if (jobLogRepository.existsByTipoJobAndStudenteIdAndDataEsecuzione(
                TipoJobLog.SOGLIA_ASSENZE_SUPERATA, studenteId, oggi)) {
            log.debug("SogliaAssenzeSuperata già notificata oggi per studente id={}", studenteId);
            return;
        }

        log.info("Soglia assenze superata per studente id={}: {}h",
                studente.getId(), String.format("%.1f", event.getOreAssenzaTotali()));

        // Notifica lo studente
        Notifica nStudente = Notifica.builder()
                .destinatario(studente)
                .tipo(TipoNotifica.SOGLIA_ASSENZE_SUPERATA)
                .titolo("Soglia assenze superata")
                .corpo(String.format("Hai accumulato %.1fh di assenze, superiori alla soglia prevista.",
                        event.getOreAssenzaTotali()))
                .priorita(Priorita.ALTA)
                .build();
        notificaRepository.save(nStudente);
        push(studente.getUsername(), nStudente);

        // Notifica tutti i tutor attivi del sistema
        utenteRepository.findByAttivoTrue().stream()
                .filter(u -> {
                    var dv = u.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class);
                    return dv != null && "TUTOR".equals(dv.value());
                })
                .forEach(tutor -> {
                    Notifica nTutor = Notifica.builder()
                            .destinatario(tutor)
                            .tipo(TipoNotifica.SOGLIA_ASSENZE_SUPERATA)
                            .titolo("Studente oltre soglia assenze")
                            .corpo(String.format("Lo studente %s %s ha superato la soglia: %.1fh di assenze.",
                                    studente.getNome(), studente.getCognome(), event.getOreAssenzaTotali()))
                            .priorita(Priorita.ALTA)
                            .build();
                    notificaRepository.save(nTutor);
                    push(tutor.getUsername(), nTutor);
                });

        JobLog entry = JobLog.builder()
                .tipoJob(TipoJobLog.SOGLIA_ASSENZE_SUPERATA)
                .studenteId(studenteId)
                .dataEsecuzione(oggi)
                .build();
        jobLogRepository.save(entry);
    }

    // ===== RESET PASSWORD =====

    /**
     * Alla richiesta di reset password, notifica tutti gli admin (segreteria).
     */
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Async("asyncExecutor")
    public void onPasswordResetRichiesto(PasswordResetRichiestoEvent event) {
        PasswordResetRequest resetReq = event.getResetRequest();
        Utente               utente   = resetReq.getUtente();

        log.debug("Evento PasswordResetRichiesto per utente id={}", utente.getId());

        List<Utente> admins = utenteRepository.findByAttivoTrue().stream()
                .filter(u -> u.getClass() == Utente.class) // ADMIN non ha sottoclasse
                .toList();

        admins.forEach(admin -> {
            Notifica n = Notifica.builder()
                    .destinatario(admin)
                    .tipo(TipoNotifica.RESET_PASSWORD_RICHIESTO)
                    .titolo("Richiesta reset password")
                    .corpo("L'utente " + utente.getNome() + " " + utente.getCognome() +
                           " (" + utente.getUsername() + ") ha richiesto il reset della password.")
                    .priorita(Priorita.ALTA)
                    .build();
            notificaRepository.save(n);
            push(admin.getUsername(), n);
        });
    }

    // ===== HELPER =====

    /**
     * Invia la notifica via WebSocket al Principal dell'utente.
     * Usa lo username come identificatore — corrisponde a {@code principal.getName()}
     * (ritorna {@code getUsername()} su {@code JwtUserPrincipal}).
     * Se il client è offline, il messaggio viene ignorato dal broker in-memory
     * ma la notifica è già persistita su DB per il recupero successivo.
     */
    private void push(String username, Notifica notifica) {
        try {
            messagingTemplate.convertAndSendToUser(
                    username, "/queue/notifiche", notificaMapper.toDto(notifica));
        } catch (Exception e) {
            // Il client può essere offline — non è un errore, la notifica è su DB
            log.debug("Push WebSocket non consegnato a {}: {}", username, e.getMessage());
        }
    }
}
