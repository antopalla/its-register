package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.PresenzaStageRequest;
import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.PresenzaStageMapper;
import it.its_register.backend.mapper.StageMapper;
import it.its_register.backend.model.PresenzaStage;
import it.its_register.backend.model.Stage;
import it.its_register.backend.model.StatoStage;
import it.its_register.backend.model.TutorAziendale;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.ConversazioneService;
import it.its_register.backend.service.definition.CurrentUserService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class StageServiceImplPresenzaContractTest {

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
    @DisplayName("firmaPresenza | presenza esplicita aggiorna record stesso giorno")
    void testFirmaPresenza_PresenzaEsistente_AggiornaRecordStessoGiorno() {
        Stage stage = buildStage();
        PresenzaStage existing = PresenzaStage.builder()
                .id(10L)
                .stage(stage)
                .data(LocalDate.of(2026, 5, 21))
                .firmata(true)
                .presente(false)
                .note("Prima assente")
                .build();
        FirmaPresenzaStageResponse dto = FirmaPresenzaStageResponse.builder().presente(true).firmata(true).build();

        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 44L)).thenReturn(Optional.of(stage));
        when(presenzaStageRepository.findByStageIdAndData(5L, LocalDate.of(2026, 5, 21))).thenReturn(Optional.of(existing));
        when(presenzaStageRepository.save(any(PresenzaStage.class))).thenAnswer(inv -> inv.getArgument(0));
        when(presenzaStageMapper.toFirmaDto(existing)).thenReturn(dto);

        FirmaPresenzaStageResponse response = stageService.firmaPresenza(5L, PresenzaStageRequest.builder()
                .data(LocalDate.of(2026, 5, 21))
                .presente(true)
                .orarioIngresso(LocalTime.of(9, 0))
                .orarioUscita(LocalTime.of(17, 0))
                .note("Recupero")
                .build());

        assertTrue(existing.isPresente());
        assertEquals(LocalTime.of(9, 0), existing.getOrarioIngresso());
        assertEquals(LocalTime.of(17, 0), existing.getOrarioUscita());
        assertEquals("Recupero", existing.getNote());
        assertTrue(response.isFirmata());
    }

    @Test
    @DisplayName("firmaPresenza | assenza firmata persiste stato esplicito con orari null")
    void testFirmaPresenza_AssenzaEsplicita_PersistenzaConOrariNull() {
        Stage stage = buildStage();
        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 44L)).thenReturn(Optional.of(stage));
        when(presenzaStageRepository.findByStageIdAndData(5L, LocalDate.of(2026, 5, 21))).thenReturn(Optional.empty());
        when(presenzaStageRepository.save(any(PresenzaStage.class))).thenAnswer(inv -> inv.getArgument(0));
        when(presenzaStageMapper.toFirmaDto(any(PresenzaStage.class)))
                .thenReturn(FirmaPresenzaStageResponse.builder().presente(false).firmata(true).build());

        stageService.firmaPresenza(5L, PresenzaStageRequest.builder()
                .data(LocalDate.of(2026, 5, 21))
                .presente(false)
                .note("Assente")
                .build());

        ArgumentCaptor<PresenzaStage> captor = ArgumentCaptor.forClass(PresenzaStage.class);
        verify(presenzaStageRepository).save(captor.capture());
        assertFalse(captor.getValue().isPresente());
        assertNull(captor.getValue().getOrarioIngresso());
        assertNull(captor.getValue().getOrarioUscita());
        assertTrue(captor.getValue().isFirmata());
    }

    @Test
    @DisplayName("firmaPresenza | minuti non interi rifiutati")
    void testFirmaPresenza_MinutiNonInteri_LanciaValidationException() {
        Stage stage = buildStage();
        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 44L)).thenReturn(Optional.of(stage));

        ValidationException exception = assertThrows(ValidationException.class, () -> stageService.firmaPresenza(
                5L,
                PresenzaStageRequest.builder()
                        .data(LocalDate.of(2026, 5, 21))
                        .presente(true)
                        .orarioIngresso(LocalTime.of(9, 30))
                        .orarioUscita(LocalTime.of(17, 0))
                        .build()));

        assertTrue(exception.getMessage().contains("orarioIngresso"));
    }

    @Test
    @DisplayName("firmaPresenza | assenza con orari rifiutata")
    void testFirmaPresenza_AssenzaConOrariPresenti_LanciaValidationException() {
        Stage stage = buildStage();
        when(currentUserService.getCurrentUserId()).thenReturn(44L);
        when(stageRepository.findByIdAndTutorAziendaleId(5L, 44L)).thenReturn(Optional.of(stage));

        ValidationException exception = assertThrows(ValidationException.class, () -> stageService.firmaPresenza(
                5L,
                PresenzaStageRequest.builder()
                        .data(LocalDate.of(2026, 5, 21))
                        .presente(false)
                        .orarioIngresso(LocalTime.of(9, 0))
                        .build()));

        assertTrue(exception.getMessage().contains("orarioIngresso"));
    }

    private Stage buildStage() {
        TutorAziendale tutor = new TutorAziendale();
        tutor.setId(44L);
        return Stage.builder()
                .id(5L)
                .stato(StatoStage.ATTIVO)
                .tutorAziendale(tutor)
                .build();
    }
}
