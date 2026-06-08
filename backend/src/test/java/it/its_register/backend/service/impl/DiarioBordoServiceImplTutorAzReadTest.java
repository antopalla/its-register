package it.its_register.backend.service.impl;

import it.its_register.backend.dto.response.TutorAzDiarioEntryResponse;
import it.its_register.backend.mapper.DiarioBordoMapper;
import it.its_register.backend.model.DiarioBordo;
import it.its_register.backend.model.Stage;
import it.its_register.backend.model.StatoDiarioBordo;
import it.its_register.backend.model.StatoStage;
import it.its_register.backend.repository.DiarioBordoRepository;
import it.its_register.backend.repository.StageRepository;
import it.its_register.backend.service.definition.CurrentUserService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class DiarioBordoServiceImplTutorAzReadTest {

    @Mock private DiarioBordoRepository diarioBordoRepository;
    @Mock private StageRepository stageRepository;
    @Mock private DiarioBordoMapper diarioBordoMapper;
    @Mock private CurrentUserService currentUserService;
    @Mock private ApplicationEventPublisher eventPublisher;

    @InjectMocks
    private DiarioBordoServiceImpl diarioBordoService;

    @Test
    @DisplayName("ottieniPerStageTutorAziendale | pending first e payload esplicito")
    void testOttieniPerStageTutorAziendale_PendingFirst_ListaOrdinataCorrettamente() {
        Stage stage = Stage.builder().id(8L).stato(StatoStage.ATTIVO).build();
        DiarioBordo inviato = DiarioBordo.builder()
                .id(1L)
                .stage(stage)
                .data(LocalDate.of(2026, 5, 20))
                .attivita("Compilazione report")
                .stato(StatoDiarioBordo.INVIATO)
                .build();
        DiarioBordo validato = DiarioBordo.builder()
                .id(2L)
                .stage(stage)
                .data(LocalDate.of(2026, 5, 19))
                .attivita("Visita clienti")
                .osservazioni("Ok")
                .stato(StatoDiarioBordo.VALIDATO)
                .build();

        when(currentUserService.getCurrentUserId()).thenReturn(33L);
        when(stageRepository.findByIdAndTutorAziendaleId(8L, 33L)).thenReturn(Optional.of(stage));
        when(diarioBordoRepository.findByStageIdOrderByPendingFirst(8L)).thenReturn(List.of(inviato, validato));

        List<TutorAzDiarioEntryResponse> response = diarioBordoService.ottieniPerStageTutorAziendale(8L);

        assertEquals(2, response.size());
        assertEquals("INVIATO", response.get(0).getStato());
        assertEquals("Compilazione report", response.get(0).getContenuto());
        assertEquals("VALIDATO", response.get(1).getStato());
        assertEquals("Ok", response.get(1).getOsservazioni());
    }
}
