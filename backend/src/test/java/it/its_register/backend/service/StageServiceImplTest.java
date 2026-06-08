package it.its_register.backend.service;

import it.its_register.backend.dto.request.PresenzaStageRequest;
import it.its_register.backend.dto.request.StageRequest;
import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.dto.response.StageDetailResponse;
import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.dto.response.TutorAzDashboardResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.PresenzaStageMapper;
import it.its_register.backend.mapper.StageMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.ConversazioneService;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.StageServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class StageServiceImplTest {

    @Mock private StageRepository         stageRepository;
    @Mock private PresenzaStageRepository presenzaStageRepository;
    @Mock private DiarioBordoRepository   diarioBordoRepository;
    @Mock private UtenteRepository        utenteRepository;
    @Mock private AziendaRepository       aziendaRepository;
    @Mock private StageMapper             stageMapper;
    @Mock private PresenzaStageMapper     presenzaStageMapper;
    @Mock private CurrentUserService      currentUserService;
    @Mock private ConversazioneService    conversazioneService;

    @InjectMocks
    private StageServiceImpl stageService;

    private Studente studente;
    private Azienda  azienda;

    @BeforeEach
    void setUp() {
        studente = new Studente();
        studente.setId(1L);
        studente.setNome("Mario");
        studente.setAnnoCorso(2);

        azienda = Azienda.builder().id(2L).ragioneSociale("Azienda Srl").build();
    }

    @Test
    @DisplayName("crea | stage creato in stato ATTIVO")
    void testCrea_Success_OperazioneRiuscita() throws Exception {
        // setup
        when(utenteRepository.findById(1L)).thenReturn(Optional.of(studente));
        when(aziendaRepository.findById(2L)).thenReturn(Optional.of(azienda));
        when(stageRepository.save(any(Stage.class))).thenAnswer(inv -> inv.getArgument(0));
        when(stageMapper.toDto(any())).thenReturn(new StageResponse());

        StageRequest request = StageRequest.builder()
                .studenteId(1L).aziendaId(2L)
                .dataInizio(LocalDate.now()).build();

        // call
        StageResponse result = stageService.crea(request);

        // assert
        assertNotNull(result);
        verify(stageRepository).save(argThat(s -> s.getStato() == StatoStage.ATTIVO));
    }

    @Test
    @DisplayName("crea | studente non trovato lancia ResourceNotFoundException")
    void testCrea_StudenteNonTrovato_LanciaResourceNotFoundException() {
        // setup
        when(utenteRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> stageService.crea(StageRequest.builder()
                        .studenteId(99L).aziendaId(2L)
                        .dataInizio(LocalDate.now()).build()));
    }

    @Test
    @DisplayName("aggiornaStato | stato aggiornato correttamente")
    void testAggiornaStato_Success_OperazioneRiuscita() throws Exception {
        // setup
        Stage stage = Stage.builder().id(5L).stato(StatoStage.ATTIVO).build();
        when(stageRepository.findById(5L)).thenReturn(Optional.of(stage));
        when(stageRepository.save(stage)).thenReturn(stage);
        when(stageMapper.toDto(stage)).thenReturn(new StageResponse());

        // call
        stageService.aggiornaStato(5L, StatoStage.COMPLETATO);

        // assert
        assertEquals(StatoStage.COMPLETATO, stage.getStato());
        verify(stageRepository).save(stage);
    }

    @Test
    @DisplayName("firmaPresenza | presenza firmata salvata")
    void testFirmaPresenza_Success_OperazioneRiuscita() throws Exception {
        // setup
        Stage stage = Stage.builder().id(5L).stato(StatoStage.ATTIVO).build();
        when(currentUserService.getCurrentUserId()).thenReturn(12L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 12L)).thenReturn(Optional.of(stage));
        when(presenzaStageRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(presenzaStageMapper.toFirmaDto(any())).thenReturn(new FirmaPresenzaStageResponse());

        PresenzaStageRequest request = PresenzaStageRequest.builder()
                .data(LocalDate.now())
                .presente(true)
                .orarioIngresso(LocalTime.of(9, 0))
                .orarioUscita(LocalTime.of(17, 0))
                .build();

        // call
        stageService.firmaPresenza(5L, request);

        // assert
        verify(presenzaStageRepository).save(argThat(p -> p.isFirmata()));
    }

    @Test
    @DisplayName("ottieniPerStudente | delega al repository")
    void testOttieniPerStudente_StudenteAutenticato_StageProprioRestituito() {
        // setup
        when(stageRepository.findByStudenteId(1L)).thenReturn(List.of());
        when(stageMapper.toDtoList(any())).thenReturn(List.of());

        // call
        List<StageResponse> result = stageService.ottieniPerStudente(1L);

        // assert
        assertNotNull(result);
        verify(stageRepository).findByStudenteId(1L);
    }

    @Test
    @DisplayName("ottieniMiei | STUDENTE vede solo il proprio stage attivo")
    void testOttieniMiei_StudenteSoloStageAttivo_ComportamentoAtteso() {
        Stage stageAttivo = Stage.builder().id(7L).stato(StatoStage.ATTIVO).build();
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(currentUserService.getCurrentUserRole()).thenReturn("STUDENTE");
        when(stageRepository.findByStudenteIdAndStato(1L, StatoStage.ATTIVO))
                .thenReturn(Optional.of(stageAttivo));
        when(stageMapper.toDtoList(any())).thenReturn(List.of(new StageResponse()));

        List<StageResponse> result = stageService.ottieniMiei();

        assertEquals(1, result.size());
        verify(stageRepository).findByStudenteIdAndStato(1L, StatoStage.ATTIVO);
        verify(stageRepository, never()).findByStudenteId(1L);
    }

    @Test
    @DisplayName("aggiorna | stage esistente aggiornato correttamente")
    void testAggiorna_Success_OperazioneRiuscita() {
        // setup
        Stage stage = Stage.builder().id(1L).stato(StatoStage.ATTIVO).build();
        when(stageRepository.findById(1L)).thenReturn(Optional.of(stage));
        when(stageRepository.save(stage)).thenReturn(stage);
        when(stageMapper.toDto(stage)).thenReturn(new StageResponse());

        it.its_register.backend.dto.request.AggiornaStageRequest req =
                it.its_register.backend.dto.request.AggiornaStageRequest.builder()
                        .dataInizio(LocalDate.now())
                        .dataFine(LocalDate.now().plusMonths(3))
                        .build();

        // call
        stageService.aggiorna(1L, req);

        // assert
        verify(stageRepository).save(stage);
    }

    @Test
    @DisplayName("aggiorna - stage non trovato | ResourceNotFoundException")
    void testAggiorna_NotFound_LanciaResourceNotFoundException() {
        // setup
        when(stageRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> stageService.aggiorna(99L,
                        it.its_register.backend.dto.request.AggiornaStageRequest.builder().build()));
    }

    @Test
    @DisplayName("ottieniPresenze | delega al repository")
    void testOttieniPresenze_Success_OperazioneRiuscita() {
        // setup — il metodo usa findByIdAndTutorAziendaleId, non findById
        Stage stage = Stage.builder().id(1L).build();
        when(currentUserService.getCurrentUserId()).thenReturn(5L);
        when(stageRepository.findByIdAndTutorAziendaleId(1L, 5L)).thenReturn(Optional.of(stage));
        when(presenzaStageRepository.findByStageIdOrderByDataDescIdDesc(1L)).thenReturn(List.of());
        when(presenzaStageMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(stageService.ottieniPresenze(1L));
    }

    @Test
    @DisplayName("ottieniMiei | TUTOR_AZ vede stage assegnati")
    void testOttieniMiei_TutorAziendale_ComportamentoAtteso() {
        // setup
        when(currentUserService.getCurrentUserId()).thenReturn(3L);
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR_AZ");
        when(stageRepository.findByTutorAziendaleId(3L)).thenReturn(List.of());
        when(stageMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(stageService.ottieniMiei());
        verify(stageRepository).findByTutorAziendaleId(3L);
    }

    @Test
    @DisplayName("firmaPresenza | completa automaticamente lo stage al raggiungimento ore")
    void testFirmaPresenza_CompletaStage_ComportamentoAtteso() {
        Stage stage = Stage.builder().id(5L).stato(StatoStage.ATTIVO).oreTotali(8).build();
        when(currentUserService.getCurrentUserId()).thenReturn(12L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 12L)).thenReturn(Optional.of(stage));
        when(presenzaStageRepository.findByStageIdAndData(eq(5L), any())).thenReturn(Optional.empty());
        when(presenzaStageRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(presenzaStageRepository.findByStageIdOrderByDataDescIdDesc(5L)).thenReturn(List.of(
                PresenzaStage.builder()
                        .firmata(true)
                        .presente(true)
                        .orarioIngresso(LocalTime.of(9, 0))
                        .orarioUscita(LocalTime.of(17, 0))
                        .build()));
        when(presenzaStageMapper.toFirmaDto(any())).thenReturn(new FirmaPresenzaStageResponse());

        stageService.firmaPresenza(5L, PresenzaStageRequest.builder()
                .data(LocalDate.now())
                .presente(true)
                .orarioIngresso(LocalTime.of(9, 0))
                .orarioUscita(LocalTime.of(17, 0))
                .build());

        assertEquals(StatoStage.COMPLETATO, stage.getStato());
        verify(stageRepository).save(stage);
    }

    @Test
    @DisplayName("firmaPresenza | orario presente false non ammesso")
    void testFirmaPresenza_OrariConPresenteFalse_RestituisceFalse() {
        Stage stage = Stage.builder().id(5L).stato(StatoStage.ATTIVO).build();
        when(currentUserService.getCurrentUserId()).thenReturn(12L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 12L)).thenReturn(Optional.of(stage));

        assertThrows(ValidationException.class, () -> stageService.firmaPresenza(5L,
                PresenzaStageRequest.builder()
                        .data(LocalDate.now())
                        .presente(false)
                        .orarioIngresso(LocalTime.of(9, 0))
                        .build()));
    }

    @Test
    @DisplayName("ottieniMiei | admin vede tutti gli stage")
    void testOttieniMiei_Admin_ListaModuliAdminRestituita() {
        when(currentUserService.getCurrentUserId()).thenReturn(99L);
        when(currentUserService.getCurrentUserRole()).thenReturn("ADMIN");
        when(stageRepository.findAll()).thenReturn(List.of(Stage.builder().id(1L).build()));
        when(stageMapper.toDtoList(any())).thenReturn(List.of(new StageResponse()));

        assertEquals(1, stageService.ottieniMiei().size());
        verify(stageRepository).findAll();
    }

    @Test
    @DisplayName("ottieniDashboardTutorAziendale | restituisce i contatori")
    void testOttieniDashboardTutorAziendale_TutorAziendaleAutenticato_DashboardRestituita() {
        when(currentUserService.getCurrentUserId()).thenReturn(4L);
        when(stageRepository.countStageAttiviSenzaFirmaPerTutorAziendale(eq(4L), any())).thenReturn(2L);
        when(diarioBordoRepository.countByTutorAziendaleAndStato(4L, StatoDiarioBordo.INVIATO)).thenReturn(3L);

        TutorAzDashboardResponse response = stageService.ottieniDashboardTutorAziendale();

        assertEquals(2, response.getPresenzeDaFirmare());
        assertEquals(3, response.getDiariDaValidare());
    }

    @Test
    @DisplayName("ottieniDettaglioTutorAziendale | costruisce il dettaglio completo")
    void testOttieniDettaglioTutorAziendale_StageAttivo_DettaglioRestituito() {
        Studente stageStudente = new Studente();
        stageStudente.setId(1L);
        stageStudente.setNome("Mario");
        stageStudente.setCognome("Rossi");
        TutorAziendale tutor = new TutorAziendale();
        tutor.setId(7L);
        tutor.setNome("Lucia");
        Azienda stageAzienda = Azienda.builder().id(8L).ragioneSociale("Azienda Srl").build();
        Stage stage = Stage.builder()
                .id(5L)
                .studente(stageStudente)
                .azienda(stageAzienda)
                .tutorAziendale(tutor)
                .dataInizio(LocalDate.of(2026, 1, 10))
                .dataFine(LocalDate.of(2026, 3, 10))
                .oreTotali(120)
                .stato(StatoStage.ATTIVO)
                .build();
        when(currentUserService.getCurrentUserId()).thenReturn(7L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 7L)).thenReturn(Optional.of(stage));
        when(diarioBordoRepository.countByStageIdAndStato(5L, StatoDiarioBordo.INVIATO)).thenReturn(2L);
        when(presenzaStageRepository.existsByStageIdAndData(eq(5L), any())).thenReturn(false);
        when(presenzaStageRepository.findFirstByStageIdOrderByDataDescIdDesc(5L))
                .thenReturn(Optional.of(PresenzaStage.builder().data(LocalDate.of(2026, 2, 20)).build()));
        when(diarioBordoRepository.findFirstByStageIdOrderByDataDescIdDesc(5L))
                .thenReturn(Optional.of(DiarioBordo.builder().data(LocalDate.of(2026, 2, 18)).build()));

        StageDetailResponse response = stageService.ottieniDettaglioTutorAziendale(5L);

        assertEquals(5L, response.getId());
        assertEquals(1, response.getPresenzeDaFirmare());
        assertEquals(2, response.getDiariDaValidare());
        assertEquals(LocalDate.of(2026, 2, 20), response.getUltimaAttivita());
    }

    @Test
    @DisplayName("elimina | con tutor aggiorna la conversazione di stage")
    void testElimina_ConTutor_StageCancellato() {
        TutorAziendale tutor = new TutorAziendale();
        tutor.setId(7L);
        Stage stage = Stage.builder()
                .id(5L)
                .studente(studente)
                .tutorAziendale(tutor)
                .build();
        when(stageRepository.findById(5L)).thenReturn(Optional.of(stage));

        stageService.elimina(5L);

        verify(stageRepository).delete(stage);
        verify(conversazioneService).rimuoviDaStageGruppo(tutor, studente);
        verify(utenteRepository).save(tutor);
    }

    @Test
    @DisplayName("elimina | senza tutor non aggiorna la conversazione")
    void testElimina_SenzaTutor_StageCancellato() {
        Stage stage = Stage.builder()
                .id(5L)
                .studente(studente)
                .build();
        when(stageRepository.findById(5L)).thenReturn(Optional.of(stage));

        stageService.elimina(5L);

        verify(stageRepository).delete(stage);
        verify(conversazioneService, never()).rimuoviDaStageGruppo(any(), any());
    }
}
