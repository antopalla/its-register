package it.its_register.backend.controller;

import it.its_register.backend.dto.request.DiarioBordoRequest;
import it.its_register.backend.dto.request.ValidaDiarioBordoRequest;
import it.its_register.backend.dto.response.DiarioBordoResponse;
import it.its_register.backend.dto.response.TutorAzDiarioEntryResponse;
import it.its_register.backend.service.definition.DiarioBordoService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

import java.util.List;

/**
 * Unit test per DiarioBordoController: verifica creazione, validazione e lettura delle voci.
 */
@ExtendWith(MockitoExtension.class)
class DiarioBordoControllerTest {

    @Mock  private DiarioBordoService    diarioBordoService;
    @InjectMocks private DiarioBordoController diarioBordoController;

    @Test
    @DisplayName("valida | voce di diario esistente | restituisce 200 OK con stato VALIDATO")
    void testValida_VoceDiarioBordoEsistente_Restituisce200OkConStatoValidato() throws Exception {
        DiarioBordoResponse resp = DiarioBordoResponse.builder().id(1L).stato("VALIDATO").build();
        when(diarioBordoService.valida(eq(1L), any())).thenReturn(resp);

        ResponseEntity<DiarioBordoResponse> result = diarioBordoController.valida(
                1L, new ValidaDiarioBordoRequest("Ottimo lavoro"));

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals("VALIDATO", result.getBody().getStato());
        verify(diarioBordoService).valida(eq(1L), any());
    }

    @Test
    @DisplayName("crea | dati diario validi | restituisce 201 Created")
    void testCrea_DatiDiarioValidi_Restituisce201Created() {
        when(diarioBordoService.crea(eq(1L), any())).thenReturn(new DiarioBordoResponse());

        ResponseEntity<DiarioBordoResponse> result = diarioBordoController.crea(
                1L, DiarioBordoRequest.builder().attivita("Attivita").build());

        assertEquals(HttpStatus.CREATED, result.getStatusCode());
    }

    @Test
    @DisplayName("ottieniMio | stage studente attivo | restituisce 200 OK")
    void testOttieniMio_StageStudenteAttivo_Restituisce200Ok() {
        when(diarioBordoService.ottieniPerStage(1L)).thenReturn(List.of());
        assertEquals(HttpStatus.OK, diarioBordoController.ottieniMio(1L).getStatusCode());
    }

    @Test
    @DisplayName("ottieniPerTutorAziendale | tutor aziendale autenticato | restituisce 200 OK")
    void testOttieniPerTutorAziendale_TutorAziendaleAutenticato_Restituisce200Ok() {
        when(diarioBordoService.ottieniPerStageTutorAziendale(1L)).thenReturn(List.of(new TutorAzDiarioEntryResponse()));
        assertEquals(HttpStatus.OK, diarioBordoController.ottieniPerTutorAziendale(1L).getStatusCode());
    }
}
