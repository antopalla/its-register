package it.its_register.backend.service;

import it.its_register.backend.event.SogliaAssenzeSuperataEvent;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.NotificaServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.data.domain.Pageable;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import it.its_register.backend.mapper.NotificaMapper;
import it.its_register.backend.dto.response.NotificaResponse;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@org.mockito.junit.jupiter.MockitoSettings(strictness = org.mockito.quality.Strictness.LENIENT)
class NotificaServiceImplTest {

    @Mock private NotificaRepository   notificaRepository;
    @Mock private LezioneRepository    lezioneRepository;
    @Mock private StageRepository      stageRepository;
    @Mock private AssenzaRepository    assenzaRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock private JobLogRepository     jobLogRepository;
    @Mock private CurrentUserService   currentUserService;
    @Mock private NotificaMapper       notificaMapper;
    @Mock private SimpMessagingTemplate messagingTemplate;
    @Mock private ApplicationEventPublisher eventPublisher;

    @InjectMocks
    private NotificaServiceImpl notificaService;

    private Studente studente;

    @BeforeEach
    void setUp() {
        studente = new Studente();
        studente.setId(1L);
        studente.setEmail("studente@test.it");
        studente.setNome("Mario");
        studente.setCognome("Rossi");
    }

    @Test
    @DisplayName("ottieniMie | restituisce notifiche ordinate per data")
    void testOttieniMie_UtenteAutenticato_RisorsePropriRestituite() throws Exception {
        // setup
        var pageable = PageRequest.of(0, 20);
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(notificaRepository.findByDestinatarioIdOrderByDataCreazioneDesc(1L, pageable))
                .thenReturn(new PageImpl<>(List.of()));

        // call
        var result = notificaService.ottieniMie(pageable);

        // assert
        assertNotNull(result);
        verify(notificaRepository).findByDestinatarioIdOrderByDataCreazioneDesc(1L, pageable);
    }

    @Test
    @DisplayName("segnaLetta | notifica marcata come letta")
    void testSegnaLetta_NotificaEsistente_NotificaMarcataLetta() throws Exception {
        // setup
        Notifica notifica = Notifica.builder()
                .destinatario(studente).tipo(TipoNotifica.NUOVO_MESSAGGIO)
                .titolo("Test").build();
        when(notificaRepository.findById(1L)).thenReturn(Optional.of(notifica));
        when(notificaRepository.save(notifica)).thenReturn(notifica);
        when(notificaMapper.toDto(notifica)).thenReturn(new NotificaResponse());

        // call
        notificaService.segnaLetta(1L);

        // assert
        assertTrue(notifica.isLetto());
        verify(notificaRepository).save(notifica);
    }

    @Test
    @DisplayName("notificaLezioniImminenti | nessuna lezione imminente | zero notifiche")
    void testNotificaLezioniImminenti_NessunLezione_NessunNotificaCreata() {
        // setup — nessuna lezione imminente
        when(lezioneRepository.findLezioniImminenti(any(), any(), any())).thenReturn(List.of());

        // call
        int count = notificaService.notificaLezioniImminenti();

        // assert
        assertEquals(0, count);
        verify(notificaRepository, never()).save(any());
    }

    @Test
    @DisplayName("notificaLezioniImminenti | lezione imminente trovata, flag settato")
    void testNotificaLezioniImminenti_LezioneImminente_NotificaLezioneImminenteCreata() {
        // setup
        Lezione lezione = Lezione.builder().id(1L).argomento("Java")
                .orarioInizio(LocalTime.now().plusMinutes(30))
                .build();
        lezione.inizializzaStatoPianificata();
        Edizione edizione = Edizione.builder().id(1L).build();
        lezione.setEdizione(edizione);

        when(lezioneRepository.findLezioniImminenti(any(), any(), any())).thenReturn(List.of(lezione));
        when(iscrizioneRepository.findByEdizioneId(1L)).thenReturn(List.of());
        lenient().when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(notificaRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        // call
        int count = notificaService.notificaLezioniImminenti();

        // assert
        assertEquals(1, count);
        assertTrue(lezione.isNotificaInviata());
    }

    @Test
    @DisplayName("notificaStudentiSenzaDiarioOggi | JobLog esistente blocca l'esecuzione")
    void testNotificaDiario_JobLogEsistente_EsecuzioneSaltata() {
        // setup — job già eseguito oggi
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(
                TipoJobLog.DIARIO_DA_COMPILARE, LocalDate.now())).thenReturn(true);

        // call
        int count = notificaService.notificaStudentiSenzaDiarioOggi();

        // assert — 0 notifiche, nessuna interazione con altri repo
        assertEquals(0, count);
        verify(stageRepository, never()).findStudentiAttiviSenzaDiarioInData(any());
    }

    @Test
    @DisplayName("notificaStudentiSenzaDiarioOggi | studente senza diario riceve notifica")
    void testNotificaDiario_StudeneSenzaDiario_NotificaDiarioDaCompilareCreata() {
        // setup
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(any(), any())).thenReturn(false);
        when(stageRepository.findStudentiAttiviSenzaDiarioInData(any())).thenReturn(List.of(studente));
        when(notificaRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(notificaMapper.toDto(any())).thenReturn(new NotificaResponse());
        when(jobLogRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        // call
        int count = notificaService.notificaStudentiSenzaDiarioOggi();

        // assert
        assertEquals(1, count);
        verify(notificaRepository).save(any());
        verify(jobLogRepository).save(any(JobLog.class));
    }

    @Test
    @DisplayName("verificaSogliaAssenze | JobLog esistente blocca esecuzione")
    void testVerificaSoglia_GiaEseguita_EsecuzioneSaltata() {
        // setup
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(
                TipoJobLog.SOGLIA_ASSENZE_SUPERATA, LocalDate.now())).thenReturn(true);

        // call
        int count = notificaService.verificaSogliaAssenze(20.0);

        // assert
        assertEquals(0, count);
        verify(iscrizioneRepository, never()).findAll();
    }

    @Test
    @DisplayName("verificaSogliaAssenze | studente oltre soglia pubblica evento")
    void testVerificaSoglia_StudenteOltreSoglia_NotificaSogliaSuperataCreata() {
        // setup
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(any(), any())).thenReturn(false);
        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .stato(StatoIscrizione.ATTIVA)
                .edizione(Edizione.builder().id(1L).build())
                .build();
        when(iscrizioneRepository.findByStato(StatoIscrizione.ATTIVA)).thenReturn(List.of(iscrizione));
        when(assenzaRepository.findStudentiOltreSoglia(1L, 20.0))
                .thenAnswer(inv -> {
                    // Costruisce List<Object[]> esplicitamente per evitare ambiguità varargs
                    java.util.List<Object[]> res = new java.util.ArrayList<>();
                    res.add(new Object[]{studente, Double.valueOf(25.0)});
                    return res;
                });
        when(jobLogRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));

        // call
        int count = notificaService.verificaSogliaAssenze(20.0);

        // assert
        assertEquals(1, count);
        verify(eventPublisher).publishEvent(any(SogliaAssenzeSuperataEvent.class));
    }

    @Test
    @DisplayName("verificaSogliaAssenze | usa le iscrizioni attive")
    void testVerificaSogliaAssenze_UsaIscrizioniAttive_SoloStudentiIscrittiFiltrati() {
        // setup
        when(jobLogRepository.existsByTipoJobAndDataEsecuzione(any(), any())).thenReturn(false);
        when(iscrizioneRepository.findByStato(StatoIscrizione.ATTIVA)).thenReturn(List.of());

        // call
        notificaService.verificaSogliaAssenze(20.0);

        verify(iscrizioneRepository).findByStato(StatoIscrizione.ATTIVA);
        verify(iscrizioneRepository, never()).findAll();
    }

    @Test
    @DisplayName("purificaNotificheVecchie | elimina le notifiche lette prima del cutoff")
    void testPurificaNotificheVecchie_TtlScaduto_NotificheRimosse() {
        // call
        notificaService.purificaNotificheVecchie(30);

        verify(notificaRepository).deleteByLettoTrueAndDataCreazioneBefore(any());
    }

    @Test
    @DisplayName("ottieniMie | usa la ricerca paginata")
    void testOttieniMie_UsaPageable_PaginazioneCorrettaApplicata() {
        // setup
        var pageable = PageRequest.of(0, 20);
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(notificaRepository.findByDestinatarioIdOrderByDataCreazioneDesc(1L, pageable))
                .thenReturn(new PageImpl<>(List.of()));

        // call
        notificaService.ottieniMie(pageable);

        verify(notificaRepository)
                .findByDestinatarioIdOrderByDataCreazioneDesc(eq(1L), any(Pageable.class));
        verify(notificaRepository, never()).findAll();
    }
}
