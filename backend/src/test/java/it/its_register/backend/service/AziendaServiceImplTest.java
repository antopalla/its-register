package it.its_register.backend.service;

import it.its_register.backend.dto.request.AziendaRequest;
import it.its_register.backend.dto.response.AziendaDetailResponse;
import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.AziendaMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.AziendaServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Test unitari per AziendaServiceImpl: CRUD e ottieniDettaglio.
 */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class AziendaServiceImplTest {

    @Mock private AziendaRepository aziendaRepository;
    @Mock private AziendaMapper     aziendaMapper;
    @Mock private StageRepository   stageRepository;
    @Mock private UtenteRepository  utenteRepository;

    @InjectMocks
    private AziendaServiceImpl aziendaService;

    @Test
    @DisplayName("crea - p_iva non duplicata | azienda salvata")
    void testCrea_Success_OperazioneRiuscita() {
        // setup
        when(aziendaRepository.existsByPIva("12345678901")).thenReturn(false);
        when(aziendaRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(aziendaMapper.toDto(any())).thenReturn(new AziendaResponse());

        // call
        AziendaResponse result = aziendaService.crea(AziendaRequest.builder()
                .ragioneSociale("Az Srl").pIva("12345678901").build());

        // assert
        assertNotNull(result);
        verify(aziendaRepository).save(any());
    }

    @Test
    @DisplayName("crea - p_iva duplicata | ConflictException")
    void testCrea_PIvaDuplicata_LanciaConflictException() {
        // setup
        when(aziendaRepository.existsByPIva("12345678901")).thenReturn(true);

        // call + assert
        assertThrows(ConflictException.class,
                () -> aziendaService.crea(AziendaRequest.builder()
                        .ragioneSociale("Az").pIva("12345678901").build()));
    }

    @Test
    @DisplayName("aggiorna - azienda trovata | dati aggiornati")
    void testAggiorna_Success_OperazioneRiuscita() {
        // setup
        Azienda azienda = Azienda.builder().id(1L).build();
        when(aziendaRepository.findById(1L)).thenReturn(Optional.of(azienda));
        when(aziendaRepository.save(azienda)).thenReturn(azienda);
        when(aziendaMapper.toDto(azienda)).thenReturn(new AziendaResponse());

        // call
        AziendaResponse result = aziendaService.aggiorna(1L,
                AziendaRequest.builder().ragioneSociale("Nuova Srl").pIva("99999999999").build());

        // assert
        assertNotNull(result);
        verify(aziendaRepository).save(azienda);
    }

    @Test
    @DisplayName("elimina - azienda non trovata | ResourceNotFoundException")
    void testElimina_NotFound_LanciaResourceNotFoundException() {
        // setup
        when(aziendaRepository.existsById(99L)).thenReturn(false);

        // call + assert
        assertThrows(ResourceNotFoundException.class, () -> aziendaService.elimina(99L));
    }

    @Test
    @DisplayName("elimina - azienda trovata | deleteById chiamato")
    void testElimina_Success_OperazioneRiuscita() {
        // setup
        when(aziendaRepository.existsById(1L)).thenReturn(true);

        // call
        aziendaService.elimina(1L);

        // assert
        verify(aziendaRepository).deleteById(1L);
    }

    @Test
    @DisplayName("ottieniDettaglio - azienda con tutor e stage | response completa")
    void testOttieniDettaglio_Success_OperazioneRiuscita() {
        // setup
        Azienda azienda = Azienda.builder()
                .id(1L).ragioneSociale("TechSrl").pIva("12345678901").build();

        TutorAziendale tutor = new TutorAziendale();
        tutor.setId(3L); tutor.setNome("T"); tutor.setCognome("A");

        Studente studente = new Studente(); studente.setId(5L);
        studente.setNome("S"); studente.setCognome("T"); studente.setAnnoCorso(2);

        Stage stage = Stage.builder()
                .id(1L).stato(StatoStage.ATTIVO)
                .dataInizio(LocalDate.now())
                .studente(studente)
                .build();

        when(aziendaRepository.findById(1L)).thenReturn(Optional.of(azienda));
        when(utenteRepository.findTutorAziendaliByAziendaId(1L)).thenReturn(List.of(tutor));
        when(stageRepository.findByAziendaId(1L)).thenReturn(List.of(stage));

        // call
        AziendaDetailResponse result = aziendaService.ottieniDettaglio(1L);

        // assert
        assertNotNull(result);
        assertEquals("TechSrl", result.getRagioneSociale());
        assertEquals(1, result.getTutorAziendali().size());
        assertEquals(1, result.getStage().size());
        assertEquals(3L, result.getTutorAziendali().get(0).getId());
    }

    @Test
    @DisplayName("ottieniDettaglio - azienda non trovata | ResourceNotFoundException")
    void testOttieniDettaglio_NotFound_LanciaResourceNotFoundException() {
        // setup
        when(aziendaRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> aziendaService.ottieniDettaglio(99L));
    }
}
