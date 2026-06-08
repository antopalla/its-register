package it.its_register.backend.service;

import it.its_register.backend.dto.request.ConversazioneRequest;
import it.its_register.backend.dto.request.PartecipanteRequest;
import it.its_register.backend.dto.response.ConversazioneResponse;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.ConversazioneMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.ConversazioneServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@org.mockito.junit.jupiter.MockitoSettings(strictness = org.mockito.quality.Strictness.LENIENT)
class ConversazioneServiceImplTest {

    @Mock private ConversazioneRepository             conversazioneRepository;
    @Mock private ConversazionePartecipanteRepository partecipanteRepository;
    @Mock private UtenteRepository                    utenteRepository;
    @Mock private ConversazioneMapper                 conversazioneMapper;
    @Mock private CurrentUserService                  currentUserService;
    @Mock private MessaggioRepository                 messaggioRepository;

    @InjectMocks
    private ConversazioneServiceImpl conversazioneService;

    private Tutor creatore;

    @BeforeEach
    void setUp() {
        creatore = new Tutor();
        creatore.setId(1L);
        creatore.setUsername("tutor_test");
    }

    @Test
    @DisplayName("ottieniMie | restituisce le conversazioni dell'utente corrente")
    void testOttieniMie_UtenteAutenticato_RisorsePropriRestituite() throws Exception {
        // setup
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(conversazioneRepository.findByPartecipanteUtenteIdFetch(1L)).thenReturn(List.of());
        when(conversazioneMapper.toDtoList(any())).thenReturn(List.of());

        // call
        List<ConversazioneResponse> result = conversazioneService.ottieniMie();

        // assert
        assertNotNull(result);
        verify(conversazioneRepository).findByPartecipanteUtenteIdFetch(1L);
    }

    @Test
    @DisplayName("crea | conversazione di gruppo creata con creatore come ADMIN_GRUPPO")
    void testCrea_Gruppo_ConversazioneGruppoCreata() throws Exception {
        // setup
        when(currentUserService.getCurrentUserReference()).thenReturn(creatore);
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(conversazioneRepository.save(any())).thenAnswer(inv -> {
            Conversazione c = inv.getArgument(0);
            c = Conversazione.builder().id(10L).tipo(TipoConversazione.GRUPPO).build();
            return c;
        });
        when(partecipanteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(conversazioneMapper.toDto(any())).thenReturn(new ConversazioneResponse());

        ConversazioneRequest request = ConversazioneRequest.builder()
                .tipo(TipoConversazione.GRUPPO).nome("Gruppo Test").partecipantiIds(List.of())
                .build();

        // call
        ConversazioneResponse result = conversazioneService.crea(request);

        // assert
        assertNotNull(result);
        verify(conversazioneRepository).save(any());
        // Il creatore viene aggiunto come ADMIN_GRUPPO
        verify(partecipanteRepository).save(argThat(p ->
                p.getRuolo() == RuoloPartecipante.ADMIN_GRUPPO));
    }

    @Test
    @DisplayName("crea | partecipanti aggiuntivi aggiunti come MEMBRO")
    void testCrea_ConPartecipantiAggiuntivi_PartecipantiAggiuntiCorrettamente() throws Exception {
        // setup
        when(currentUserService.getCurrentUserReference()).thenReturn(creatore);
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        Studente studente = new Studente(); studente.setId(5L);
        when(utenteRepository.findById(5L)).thenReturn(Optional.of(studente));
        when(conversazioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(partecipanteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(conversazioneMapper.toDto(any())).thenReturn(new ConversazioneResponse());

        ConversazioneRequest request = ConversazioneRequest.builder()
                .tipo(TipoConversazione.GRUPPO).nome("Test")
                .partecipantiIds(List.of(5L)).build();

        // call
        conversazioneService.crea(request);

        // assert — 2 save: ADMIN_GRUPPO (creatore) + MEMBRO (studente)
        verify(partecipanteRepository, times(2)).save(any());
    }

    @Test
    @DisplayName("aggiungiPartecipante | utente non trovato lancia ResourceNotFoundException")
    void testAggiungiPartecipante_NonTrovato_LanciaResourceNotFoundException() {
        // setup
        Conversazione conv = Conversazione.builder().id(1L).build();
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conv));
        when(utenteRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> conversazioneService.aggiungiPartecipante(1L,
                        new PartecipanteRequest(99L)));
    }

    @Test
    @DisplayName("elimina | conversazione DIRETTA con partecipante eliminata correttamente")
    void testElimina_ConversazioneDiretta_Success() {
        // setup
        Conversazione conv = Conversazione.builder()
                .id(1L).tipo(TipoConversazione.DIRETTA).build();
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conv));
        when(currentUserService.getCurrentUserId()).thenReturn(10L);
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 10L)).thenReturn(true);

        // call
        conversazioneService.elimina(1L);

        // assert
        verify(conversazioneRepository).delete(conv);
    }

    @Test
    @DisplayName("elimina - conversazione GRUPPO | ValidationException (non eliminabile manualmente)")
    void testElimina_Gruppo_ValidationException() {
        // setup
        Conversazione conv = Conversazione.builder()
                .id(1L).tipo(TipoConversazione.GRUPPO).build();
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conv));

        // call + assert
        assertThrows(ValidationException.class, () -> conversazioneService.elimina(1L));
    }

    @Test
    @DisplayName("elimina - utente non partecipante | ForbiddenException")
    void testElimina_NonPartecipante_ForbiddenException() {
        // setup
        Conversazione conv = Conversazione.builder()
                .id(1L).tipo(TipoConversazione.DIRETTA).build();
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conv));
        when(currentUserService.getCurrentUserId()).thenReturn(99L);
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 99L)).thenReturn(false);

        // call + assert
        assertThrows(ForbiddenException.class, () -> conversazioneService.elimina(1L));
    }

    @Test
    @DisplayName("creaOAggiungiAStageGruppo | nuovo gruppo creato se tutorAz non ha conversazione")
    void testCreaOAggiungiAStageGruppo_NuovaConversazione_ComportamentoAtteso() {
        // setup — tutorAz senza conversazioneStage
        TutorAziendale tutorAz = new TutorAziendale();
        tutorAz.setId(3L); tutorAz.setNome("T"); tutorAz.setCognome("A");
        tutorAz.setConversazioneStage(null);

        Studente studente = new Studente();
        studente.setId(5L);

        Conversazione nuovaConv = Conversazione.builder().id(10L).build();
        when(conversazioneRepository.save(any())).thenReturn(nuovaConv);
        when(partecipanteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(10L, 5L)).thenReturn(false);

        // call
        conversazioneService.creaOAggiungiAStageGruppo(tutorAz, studente);

        // assert — conversazione salvata + 2 partecipanti (tutorAz + studente)
        verify(conversazioneRepository).save(any());
        verify(partecipanteRepository, times(2)).save(any());
    }

     @Test
     @DisplayName("rimuoviDaStageGruppo - convStage null | metodo termina senza azioni")
     void testRimuoviDaStageGruppo_ConvNull_NoOp() {
         // setup — tutorAz senza conversazione stage
         TutorAziendale tutorAz = new TutorAziendale();
         tutorAz.setId(3L);
         tutorAz.setConversazioneStage(null);

         Studente studente = new Studente();
         studente.setId(5L);

         // call
         conversazioneService.rimuoviDaStageGruppo(tutorAz, studente);

         // assert — nessuna interazione con i repository
         verifyNoInteractions(partecipanteRepository, conversazioneRepository);
     }

     @Test
     @DisplayName("rimuoviDaStageGruppo | rimuove studente e cancella gruppo se ultimo membro")
     void testRimuoviDaStageGruppo_UltimoMembro_EliminaConversazione() {
         // setup — tutorAz con conversazione stage, studente è l'unico membro
         TutorAziendale tutorAz = new TutorAziendale();
         tutorAz.setId(3L);
         Conversazione conv = Conversazione.builder().id(10L).build();
         tutorAz.setConversazioneStage(conv);

         Studente studente = new Studente(); studente.setId(5L);

         ConversazionePartecipante part = ConversazionePartecipante.builder()
                 .utente(studente).build();
         when(partecipanteRepository.findByConversazioneIdAndUtenteId(10L, 5L))
                 .thenReturn(Optional.of(part));
         when(partecipanteRepository.countByConversazioneIdAndRuolo(10L, RuoloPartecipante.MEMBRO))
                 .thenReturn(0L); // nessun altro membro: il gruppo viene eliminato

         // call
         conversazioneService.rimuoviDaStageGruppo(tutorAz, studente);

         // assert — partecipante rimosso e conversazione eliminata
         verify(partecipanteRepository).delete(part);
         verify(conversazioneRepository).delete(conv);
     }

     @Test
     @DisplayName("aggiungiPartecipante | partecipante aggiunto correttamente")
     void testAggiungiPartecipante_Success_OperazioneRiuscita() {
         // setup
         Conversazione conv = Conversazione.builder().id(1L).build();
         Utente utente = new Tutor(); utente.setId(5L);
         when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conv));
         when(utenteRepository.findById(5L)).thenReturn(Optional.of(utente));
         when(partecipanteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
         when(conversazioneMapper.toDto(any())).thenReturn(new ConversazioneResponse());

         // call
         conversazioneService.aggiungiPartecipante(1L, new PartecipanteRequest(5L));

         // assert — partecipante salvato
         verify(partecipanteRepository).save(any());
     }

    @Test
    @DisplayName("ottieniMie | arricchisce il timestamp dell'ultimo messaggio")
    void testOttieniMie_ConUltimoMessaggio_ComportamentoAtteso() {
        ConversazioneResponse response = new ConversazioneResponse();
        response.setId(10L);

        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(conversazioneRepository.findByPartecipanteUtenteIdFetch(1L)).thenReturn(List.of(new Conversazione()));
        when(conversazioneMapper.toDtoList(any())).thenReturn(List.of(response));
        when(messaggioRepository.findLatestTimestampByConversazioneIds(List.of(10L)))
                .thenReturn(java.util.List.<Object[]>of(
                        new Object[]{10L, java.time.LocalDateTime.of(2026, 5, 27, 10, 30)}));

        List<ConversazioneResponse> result = conversazioneService.ottieniMie();

        assertEquals(java.time.LocalDateTime.of(2026, 5, 27, 10, 30),
                result.getFirst().getUltimoMessaggioTimestamp());
    }

    @Test
    @DisplayName("crea | diretta non consentita tra ruoli incompatibili")
    void testCrea_Diretta_RuoloNonConsentito() {
        Studente studente = new Studente();
        studente.setId(5L);

        when(currentUserService.getCurrentUserReference()).thenReturn(creatore);
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(currentUserService.getCurrentUserRole()).thenReturn("DOCENTE");
        when(utenteRepository.findById(5L)).thenReturn(Optional.of(studente));

        ConversazioneRequest request = ConversazioneRequest.builder()
                .tipo(TipoConversazione.DIRETTA)
                .partecipantiIds(List.of(5L))
                .build();

        assertThrows(ForbiddenException.class, () -> conversazioneService.crea(request));
    }

    @Test
    @DisplayName("crea | diretta esistente restituita senza crearne una nuova")
    void testCrea_Diretta_Esistente() {
        TutorAziendale tutorAziendale = new TutorAziendale();
        tutorAziendale.setId(6L);
        Conversazione esistente = Conversazione.builder().id(44L).tipo(TipoConversazione.DIRETTA).build();
        ConversazioneResponse response = new ConversazioneResponse();
        response.setId(44L);

        when(currentUserService.getCurrentUserReference()).thenReturn(creatore);
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(utenteRepository.findById(6L)).thenReturn(Optional.of(tutorAziendale));
        when(conversazioneRepository.findDirettaTra(1L, 6L)).thenReturn(Optional.of(esistente));
        when(conversazioneMapper.toDto(esistente)).thenReturn(response);

        ConversazioneResponse result = conversazioneService.crea(ConversazioneRequest.builder()
                .tipo(TipoConversazione.DIRETTA)
                .partecipantiIds(List.of(6L))
                .build());

        assertEquals(44L, result.getId());
        verify(conversazioneRepository, never()).save(any());
    }

    @Test
    @DisplayName("rimuoviDaStageGruppo | mantiene la conversazione se restano membri")
    void testRimuoviDaStageGruppo_MembriResidui_GruppoMantenutoPerMembriResidui() {
        TutorAziendale tutorAz = new TutorAziendale();
        tutorAz.setId(3L);
        Conversazione conv = Conversazione.builder().id(10L).build();
        tutorAz.setConversazioneStage(conv);

        Studente studente = new Studente();
        studente.setId(5L);

        ConversazionePartecipante part = ConversazionePartecipante.builder()
                .utente(studente)
                .build();
        when(partecipanteRepository.findByConversazioneIdAndUtenteId(10L, 5L))
                .thenReturn(Optional.of(part));
        when(partecipanteRepository.countByConversazioneIdAndRuolo(10L, RuoloPartecipante.MEMBRO))
                .thenReturn(2L);

        conversazioneService.rimuoviDaStageGruppo(tutorAz, studente);

        verify(partecipanteRepository).delete(part);
        verify(conversazioneRepository, never()).delete(any());
        assertEquals(conv, tutorAz.getConversazioneStage());
    }
}
