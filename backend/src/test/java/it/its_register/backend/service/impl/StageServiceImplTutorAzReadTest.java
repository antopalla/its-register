package it.its_register.backend.service.impl;

import it.its_register.backend.dto.response.StageDetailResponse;
import it.its_register.backend.dto.response.TutorAzDashboardResponse;
import it.its_register.backend.mapper.PresenzaStageMapper;
import it.its_register.backend.mapper.StageMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.ConversazioneService;
import it.its_register.backend.service.definition.CurrentUserService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class StageServiceImplTutorAzReadTest {

    @Mock private StageRepository stageRepository;
    @Mock private PresenzaStageRepository presenzaStageRepository;
    @Mock private DiarioBordoRepository diarioBordoRepository;
    @Mock private UtenteRepository utenteRepository;
    @Mock private AziendaRepository aziendaRepository;
    @Mock private StageMapper stageMapper;
    @Mock private PresenzaStageMapper presenzaStageMapper;
    @Mock private CurrentUserService currentUserService;
    @Mock private ConversazioneService conversazioneService;

    @InjectMocks
    private StageServiceImpl stageService;

    @Test
    @DisplayName("ottieniDashboardTutorAziendale | contatori backend per tutor corrente")
    void testOttieniDashboardTutorAziendale_ContatoriBackend_ValoriCorretti() {
        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.countStageAttiviSenzaFirmaPerTutorAziendale(44L, LocalDate.now())).thenReturn(3L);
        when(diarioBordoRepository.countByTutorAziendaleAndStato(44L, StatoDiarioBordo.INVIATO)).thenReturn(2L);

        TutorAzDashboardResponse response = stageService.ottieniDashboardTutorAziendale();

        assertEquals(3, response.getPresenzeDaFirmare());
        assertEquals(2, response.getDiariDaValidare());
    }

    @Test
    @DisplayName("ottieniDettaglioTutorAziendale | dettaglio dedicato con ultima attivita e pending counter")
    void testOttieniDettaglioTutorAziendale_ConUltimaAttivita_DettaglioCompleto() {
        Stage stage = buildStage();
        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 44L)).thenReturn(Optional.of(stage));
        when(diarioBordoRepository.countByStageIdAndStato(5L, StatoDiarioBordo.INVIATO)).thenReturn(4L);
        when(presenzaStageRepository.existsByStageIdAndData(5L, LocalDate.now())).thenReturn(false);
        when(presenzaStageRepository.findFirstByStageIdOrderByDataDescIdDesc(5L))
                .thenReturn(Optional.of(PresenzaStage.builder().data(LocalDate.of(2026, 5, 20)).build()));
        when(diarioBordoRepository.findFirstByStageIdOrderByDataDescIdDesc(5L))
                .thenReturn(Optional.of(DiarioBordo.builder().data(LocalDate.of(2026, 5, 19)).build()));

        StageDetailResponse response = stageService.ottieniDettaglioTutorAziendale(5L);

        assertEquals(5L, response.getId());
        assertEquals(4, response.getDiariDaValidare());
        assertEquals(1, response.getPresenzeDaFirmare());
        assertEquals(LocalDate.of(2026, 5, 20), response.getUltimaAttivita());
        assertEquals("Ada", response.getStudenteNome());
        assertEquals("Acme", response.getAziendaNome());
    }

    @Test
    @DisplayName("ottieniDettaglioTutorAziendale | ultima attivita nulla senza presenze o diari")
    void testOttieniDettaglioTutorAziendale_SenzaPresenzeODiari_UltimaAttivitaNulla() {
        Stage stage = buildStage();
        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 44L)).thenReturn(Optional.of(stage));
        when(diarioBordoRepository.countByStageIdAndStato(5L, StatoDiarioBordo.INVIATO)).thenReturn(0L);
        when(presenzaStageRepository.existsByStageIdAndData(5L, LocalDate.now())).thenReturn(true);
        when(presenzaStageRepository.findFirstByStageIdOrderByDataDescIdDesc(5L)).thenReturn(Optional.empty());
        when(diarioBordoRepository.findFirstByStageIdOrderByDataDescIdDesc(5L)).thenReturn(Optional.empty());

        StageDetailResponse response = stageService.ottieniDettaglioTutorAziendale(5L);

        assertEquals(0, response.getDiariDaValidare());
        assertEquals(0, response.getPresenzeDaFirmare());
        assertNull(response.getUltimaAttivita());
    }

    private Stage buildStage() {
        Studente studente = new Studente();
        studente.setId(7L);
        studente.setNome("Ada");
        studente.setCognome("Lovelace");

        Azienda azienda = Azienda.builder().id(9L).ragioneSociale("Acme").build();
        TutorAziendale tutor = new TutorAziendale();
        tutor.setId(44L);
        tutor.setNome("Tiziano");

        return Stage.builder()
                .id(5L)
                .dataInizio(LocalDate.of(2026, 5, 1))
                .dataFine(LocalDate.of(2026, 6, 1))
                .oreTotali(120)
                .stato(StatoStage.ATTIVO)
                .studente(studente)
                .azienda(azienda)
                .tutorAziendale(tutor)
                .build();
    }
}
