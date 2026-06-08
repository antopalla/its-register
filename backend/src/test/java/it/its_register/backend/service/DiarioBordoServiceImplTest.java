package it.its_register.backend.service;

import it.its_register.backend.dto.request.DiarioBordoRequest;
import it.its_register.backend.dto.request.ValidaDiarioBordoRequest;
import it.its_register.backend.event.DiarioBordoValidatoEvent;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.DiarioBordoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.DiarioBordoServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class DiarioBordoServiceImplTest {

    @Mock private DiarioBordoRepository  diarioBordoRepository;
    @Mock private StageRepository        stageRepository;
    @Mock private DiarioBordoMapper      diarioBordoMapper;
    @Mock private it.its_register.backend.service.definition.CurrentUserService currentUserService;
    @Mock private ApplicationEventPublisher eventPublisher;

    @InjectMocks
    private DiarioBordoServiceImpl diarioBordoService;

    private Stage     stage;
    private DiarioBordo voce;

    @BeforeEach
    void setUp() {
        Studente studente = new Studente();
        studente.setId(1L);

        stage = Stage.builder().id(5L).studente(studente).stato(StatoStage.ATTIVO).build();

        voce = DiarioBordo.builder()
                .id(10L)
                .stage(stage)
                .data(LocalDate.now())
                .attivita("Attività test")
                .stato(StatoDiarioBordo.INVIATO)
                .build();
    }

    @Test
    @DisplayName("crea | voce diario creata con stato BOZZA")
    void testCrea_StatoBozza_ComportamentoAtteso() throws Exception {
        // setup
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(stageRepository.findByIdAndStudenteIdAndStato(5L, 1L, StatoStage.ATTIVO))
                .thenReturn(Optional.of(stage));
        when(diarioBordoRepository.save(any(DiarioBordo.class))).thenAnswer(inv -> inv.getArgument(0));
        when(diarioBordoMapper.toDto(any())).thenReturn(null);

        DiarioBordoRequest request = new DiarioBordoRequest(LocalDate.now(), "Attività", null, null);

        // call
        diarioBordoService.crea(5L, request);

        // assert
        ArgumentCaptor<DiarioBordo> captor = ArgumentCaptor.forClass(DiarioBordo.class);
        verify(diarioBordoRepository).save(captor.capture());
        assertEquals(StatoDiarioBordo.BOZZA, captor.getValue().getStato());
    }

    @Test
    @DisplayName("ottieniPerStage | studente puo leggere solo il proprio stage attivo")
    void testOttieniPerStage_UsaOwnershipStageAttivo_ComportamentoAtteso() {
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(stageRepository.findByIdAndStudenteIdAndStato(5L, 1L, StatoStage.ATTIVO))
                .thenReturn(Optional.of(stage));
        when(diarioBordoRepository.findByStageId(5L)).thenReturn(java.util.List.of(voce));
        when(diarioBordoMapper.toDtoList(any())).thenReturn(java.util.List.of());

        diarioBordoService.ottieniPerStage(5L);

        verify(stageRepository).findByIdAndStudenteIdAndStato(5L, 1L, StatoStage.ATTIVO);
        verify(diarioBordoRepository).findByStageId(5L);
    }

    @Test
    @DisplayName("valida | stato cambia a VALIDATO e DiarioBordoValidatoEvent pubblicato")
    void testValida_EventoPubblicato_ComportamentoAtteso() throws Exception {
        // setup
        when(diarioBordoRepository.findById(10L)).thenReturn(Optional.of(voce));
        when(diarioBordoRepository.save(voce)).thenReturn(voce);
        when(diarioBordoMapper.toDto(voce)).thenReturn(null);

        // call
        diarioBordoService.valida(10L, new ValidaDiarioBordoRequest("Ottimo lavoro"));

        // assert
        assertEquals(StatoDiarioBordo.VALIDATO, voce.getStato());
        assertEquals("Ottimo lavoro", voce.getOsservazioni());
        verify(eventPublisher).publishEvent(any(DiarioBordoValidatoEvent.class));
    }

    @Test
    @DisplayName("valida | voce non trovata lancia ResourceNotFoundException")
    void testValida_NonTrovata_LanciaResourceNotFoundException() {
        // setup
        when(diarioBordoRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> diarioBordoService.valida(99L, new ValidaDiarioBordoRequest(null)));
    }

    @Test
    @DisplayName("ottieniPerStageTutorAziendale | restituisce le voci ordinate per il tutor aziendale")
    void testOttieniPerStageTutorAziendale_StageAttivo_ListaDiariRestituita() {
        when(currentUserService.getCurrentUserId()).thenReturn(9L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 9L)).thenReturn(Optional.of(stage));
        when(diarioBordoRepository.findByStageIdOrderByPendingFirst(5L)).thenReturn(List.of(voce));

        var result = diarioBordoService.ottieniPerStageTutorAziendale(5L);

        assertEquals(1, result.size());
        assertEquals(10L, result.getFirst().getId());
        assertEquals(5L, result.getFirst().getStageId());
        assertEquals("Attività test", result.getFirst().getContenuto());
    }

    @Test
    @DisplayName("ottieniPerStageTutorAziendale | stage non associato lancia eccezione")
    void testOttieniPerStageTutorAziendale_NonTrovato_LanciaResourceNotFoundException() {
        when(currentUserService.getCurrentUserId()).thenReturn(9L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 9L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class,
                () -> diarioBordoService.ottieniPerStageTutorAziendale(5L));
    }
}
