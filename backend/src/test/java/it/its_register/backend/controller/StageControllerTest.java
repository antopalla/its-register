package it.its_register.backend.controller;

import it.its_register.backend.dto.request.AggiornaStageRequest;
import it.its_register.backend.dto.request.PresenzaStageRequest;
import it.its_register.backend.dto.request.StageRequest;
import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.dto.response.StageDetailResponse;
import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.dto.response.TutorAzDashboardResponse;
import it.its_register.backend.model.StatoStage;
import it.its_register.backend.service.definition.StageService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.when;

/**
 * Unit test per StageController: verifica gli status HTTP di tutti gli endpoint.
 */
@ExtendWith(MockitoExtension.class)
class StageControllerTest {

    @Mock private StageService stageService;
    @InjectMocks private StageController stageController;

    @Test
    @DisplayName("crea | dati stage validi | restituisce 201 Created")
    void testCrea_DatiStageValidi_Restituisce201Created() {
        when(stageService.crea(any())).thenReturn(new StageResponse());
        ResponseEntity<StageResponse> response = stageController.crea(
                StageRequest.builder().studenteId(1L).aziendaId(1L).dataInizio(LocalDate.now()).build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("aggiornaStato | stato valido | restituisce 200 OK")
    void testAggiornaStato_StatoValido_Restituisce200Ok() {
        when(stageService.aggiornaStato(1L, StatoStage.COMPLETATO)).thenReturn(new StageResponse());
        assertEquals(HttpStatus.OK, stageController.aggiornaStato(1L, StatoStage.COMPLETATO).getStatusCode());
    }

    @Test
    @DisplayName("firmaPresenza | dati presenza validi | restituisce 201 Created")
    void testFirmaPresenza_DatiPresenzaValidi_Restituisce201Created() {
        when(stageService.firmaPresenza(anyLong(), any())).thenReturn(new FirmaPresenzaStageResponse());
        ResponseEntity<FirmaPresenzaStageResponse> response = stageController.firmaPresenza(1L,
                PresenzaStageRequest.builder()
                        .data(LocalDate.now())
                        .presente(true)
                        .orarioIngresso(LocalTime.of(9, 0))
                        .orarioUscita(LocalTime.of(17, 0))
                        .build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("endpoint lettura e aggiornamento | stage esistente | tutti restituiscono status attesi")
    void testEndpointLetturaEAggiornamento_StageEsistente_TuttiRestituisconoStatusAttesi() {
        when(stageService.ottieniMiei()).thenReturn(List.of());
        when(stageService.ottieniDashboardTutorAziendale()).thenReturn(new TutorAzDashboardResponse());
        when(stageService.ottieniDettaglioTutorAziendale(1L)).thenReturn(new StageDetailResponse());
        when(stageService.aggiorna(anyLong(), any())).thenReturn(new StageResponse());
        when(stageService.ottieniPresenze(1L)).thenReturn(List.of());

        assertEquals(HttpStatus.OK, stageController.ottieniMiei().getStatusCode());
        assertEquals(HttpStatus.OK, stageController.ottieniDashboardTutorAziendale().getStatusCode());
        assertEquals(HttpStatus.OK, stageController.ottieniDettaglioTutorAziendale(1L).getStatusCode());
        assertEquals(HttpStatus.OK,
                stageController.aggiorna(1L, AggiornaStageRequest.builder().oreTotali(120).build()).getStatusCode());
        assertEquals(HttpStatus.OK, stageController.ottieniPresenze(1L).getStatusCode());

        doNothing().when(stageService).elimina(1L);
        assertEquals(HttpStatus.NO_CONTENT, stageController.elimina(1L).getStatusCode());
    }
}
