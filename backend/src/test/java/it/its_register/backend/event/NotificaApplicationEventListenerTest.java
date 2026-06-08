package it.its_register.backend.event;

import it.its_register.backend.event.listener.NotificaApplicationEventListener;
import it.its_register.backend.mapper.NotificaMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.test.util.ReflectionTestUtils;
import it.its_register.backend.dto.response.NotificaResponse;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class NotificaApplicationEventListenerTest {

    @Mock private NotificaRepository    notificaRepository;
    @Mock private UtenteRepository      utenteRepository;
    @Mock private AssenzaRepository     assenzaRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock private JobLogRepository      jobLogRepository;
    @Mock private NotificaMapper        notificaMapper;
    @Mock private SimpMessagingTemplate messagingTemplate;
    @Mock private ApplicationEventPublisher eventPublisher;

    @InjectMocks
    private NotificaApplicationEventListener listener;

    private Studente studente;
    private Tutor tutor;

    @BeforeEach
    void setUp() {
        studente = new Studente();
        studente.setId(1L);
        studente.setUsername("studente_test");
        studente.setEmail("studente@test.it");
        studente.setNome("Mario");
        studente.setCognome("Rossi");

        tutor = new Tutor();
        tutor.setId(2L);
        tutor.setUsername("tutor_test");
        tutor.setEmail("tutor@test.it");

        when(notificaRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(notificaMapper.toDto(any())).thenReturn(new NotificaResponse());

        // Inietta la soglia — @Value non viene processato da Mockito @InjectMocks
        ReflectionTestUtils.setField(listener, "sogliaOre", 20.0);
    }

    @Test
    @DisplayName("onCircolarePublicata | crea notifica per ogni destinatario e fa push")
    void testOnCircolarePublicata_EventoRicevuto_NotificaCreata() {
        // setup
        Circolare circolare = Circolare.builder()
                .id(1L).titolo("Test").corpo("Corpo").priorita(Priorita.NORMALE).build();
        List<Utente> destinatari = List.of(studente, tutor);

        // call
        listener.onCircolarePublicata(new CircolarePublicataEvent(this, circolare, destinatari));

        // assert — 2 notifiche salvate, 2 push inviati
        verify(notificaRepository, times(2)).save(argThat(n ->
                n.getTipo() == TipoNotifica.NUOVA_CIRCOLARE));
        verify(messagingTemplate, times(2)).convertAndSendToUser(
                any(), eq("/queue/notifiche"), any());
    }

    @Test
    @DisplayName("onVotoPubblicato | notifica VOTO_PUBBLICATO per lo studente")
    void testOnVotoPubblicato_EventoRicevuto_NotificaCreata() {
        // setup
        Modulo modulo = Modulo.builder().id(1L).nome("Java 21").build();
        Voto voto = Voto.builder().id(1L).valore(8.0).modulo(modulo).build();

        // call
        listener.onVotoPubblicato(new VotoPubblicatoEvent(this, voto, studente));

        // assert
        verify(notificaRepository).save(argThat(n ->
                n.getTipo() == TipoNotifica.VOTO_PUBBLICATO &&
                n.getDestinatario().getId().equals(1L)));
        verify(messagingTemplate).convertAndSendToUser(
                eq("studente_test"), eq("/queue/notifiche"), any());
    }

    @Test
    @DisplayName("onDiarioBordoValidato | notifica DIARIO_VALIDATO per lo studente")
    void testOnDiarioBordoValidato_EventoRicevuto_NotificaCreata() {
        // setup
        Stage stage = Stage.builder().studente(studente).build();
        DiarioBordo voce = DiarioBordo.builder()
                .id(1L).stage(stage).data(LocalDate.now())
                .stato(StatoDiarioBordo.VALIDATO).build();

        // call
        listener.onDiarioBordoValidato(new DiarioBordoValidatoEvent(this, voce));

        // assert
        verify(notificaRepository).save(argThat(n ->
                n.getTipo() == TipoNotifica.DIARIO_VALIDATO));
        verify(messagingTemplate).convertAndSendToUser(
                eq("studente_test"), eq("/queue/notifiche"), any());
    }

    @Test
    @DisplayName("onAssenzaRegistrata | notifica ASSENZA_REGISTRATA + check soglia se superata")
    void testOnAssenzaRegistrata_ConSogliaSuperata_ComportamentoAtteso() {
        // setup
        Lezione lezione = Lezione.builder().id(1L).argomento("Java")
                .data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0)).build();
        lezione.inizializzaStatoPianificata();

        Assenza assenza = Assenza.builder()
                .studente(studente).lezione(lezione)
                .tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0)).build();

        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .stato(StatoIscrizione.ATTIVA)
                .edizione(Edizione.builder().id(1L).build()).build();
        when(iscrizioneRepository.findByStudenteIdAndStato(1L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.of(iscrizione));
        // Ore assenza oltre la soglia (default 20h in test)
        when(assenzaRepository.calcolaOreTotaliStudente(1L, 1L)).thenReturn(25.0);

        // call
        listener.onAssenzaRegistrata(new AssenzaRegistrataEvent(this, lezione, assenza));

        // assert — notifica assenza + evento soglia pubblicato
        verify(notificaRepository).save(argThat(n ->
                n.getTipo() == TipoNotifica.ASSENZA_REGISTRATA));
        verify(eventPublisher).publishEvent(any(SogliaAssenzeSuperataEvent.class));
    }

    @Test
    @DisplayName("onAssenzaRegistrata | sotto soglia non pubblica SogliaEvent")
    void testOnAssenzaRegistrata_SottoSoglia_ComportamentoAtteso() {
        // setup
        Lezione lezione = Lezione.builder().id(1L).argomento("Test")
                .data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(10, 0)).build();
        lezione.inizializzaStatoPianificata();

        Assenza assenza = Assenza.builder()
                .studente(studente).lezione(lezione)
                .tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(10, 0)).build();

        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .stato(StatoIscrizione.ATTIVA)
                .edizione(Edizione.builder().id(1L).build()).build();
        when(iscrizioneRepository.findByStudenteIdAndStato(1L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.of(iscrizione));
        when(assenzaRepository.calcolaOreTotaliStudente(1L, 1L)).thenReturn(5.0); // sotto 20h

        // call
        listener.onAssenzaRegistrata(new AssenzaRegistrataEvent(this, lezione, assenza));

        // assert — notifica assenza ma NO evento soglia
        verify(notificaRepository).save(any());
        verify(eventPublisher, never()).publishEvent(any());
    }

    @Test
    @DisplayName("onSogliaAssenzeSuperata | notifica studente e tutti i tutor")
    void testOnSogliaAssenzeSuperata_EventoRicevuto_NotificaCreata() {
        // setup
        Edizione edizione = Edizione.builder().id(1L).nome("Corso").build();
        Tutor tutor2 = new Tutor(); tutor2.setId(3L); tutor2.setEmail("t2@test.it");
        when(utenteRepository.findByAttivoTrue()).thenReturn(List.of(studente, tutor, tutor2));
        when(jobLogRepository.existsByTipoJobAndStudenteIdAndDataEsecuzione(any(), any(), any()))
                .thenReturn(false);
        when(jobLogRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        // call
        listener.onSogliaAssenzeSuperata(
                new SogliaAssenzeSuperataEvent(this, studente, edizione, 25.0));

        // assert — notifica per studente + 2 tutor = 3 save
        verify(notificaRepository, times(3)).save(any());
    }

    @Test
    @DisplayName("onSogliaAssenzeSuperata | doppia chiamata stessa data genera una sola notifica")
    void testOnSogliaAssenzeSuperata_Idempotente_ComportamentoAtteso() {
        Edizione edizione = Edizione.builder().id(1L).nome("Corso").build();
        when(jobLogRepository.existsByTipoJobAndStudenteIdAndDataEsecuzione(any(), any(), any()))
                .thenReturn(false)
                .thenReturn(true);
        when(utenteRepository.findByAttivoTrue()).thenReturn(List.of(studente));
        when(jobLogRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        SogliaAssenzeSuperataEvent event =
                new SogliaAssenzeSuperataEvent(this, studente, edizione, 25.0);

        listener.onSogliaAssenzeSuperata(event);
        listener.onSogliaAssenzeSuperata(event);

        verify(notificaRepository, times(1)).save(argThat(n ->
                n.getTipo() == TipoNotifica.SOGLIA_ASSENZE_SUPERATA));
        verify(jobLogRepository, times(1)).save(any(JobLog.class));
    }

    @Test
    @DisplayName("onPasswordResetRichiesto | notifica tutti gli ADMIN")
    void testOnPasswordResetRichiesto_EventoRicevuto_NotificaCreata() {
        // setup
        Utente admin = new Utente(); // classe base = ADMIN
        admin.setId(10L); admin.setEmail("admin@test.it");
        PasswordResetRequest resetReq = PasswordResetRequest.builder()
                .utente(studente).stato(StatoReset.APERTA).build();
        when(utenteRepository.findByAttivoTrue()).thenReturn(List.of(admin, studente));
        // studente è Studente.class != Utente.class → non notificato

        // call
        listener.onPasswordResetRichiesto(new PasswordResetRichiestoEvent(this, resetReq));

        // assert — solo l'admin riceve la notifica
        verify(notificaRepository, times(1)).save(argThat(n ->
                n.getTipo() == TipoNotifica.RESET_PASSWORD_RICHIESTO));
    }
}
