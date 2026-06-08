package it.its_register.backend.controller;

import it.its_register.backend.dto.request.AggiornaMontOreRequest;
import it.its_register.backend.dto.request.DocenteModuloRequest;
import it.its_register.backend.dto.request.EdizioneRequest;
import it.its_register.backend.dto.request.IscrizioneRequest;
import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.model.StatoEdizione;
import it.its_register.backend.service.definition.EdizioneService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.when;

/**
 * Unit test per EdizioneController: verifica gli status HTTP di tutti gli endpoint.
 */
@ExtendWith(MockitoExtension.class)
class EdizioneControllerTest {

    @Mock private EdizioneService edizioneService;
    @InjectMocks private EdizioneController edizioneController;

    @Test
    @DisplayName("ottieni | lista edizioni | restituisce 200 OK")
    void testOttieni_ListaEdizioni_Restituisce200Ok() {
        when(edizioneService.ottieniTutte()).thenReturn(List.of());
        assertEquals(HttpStatus.OK, edizioneController.ottieni().getStatusCode());
    }

    @Test
    @DisplayName("crea | dati validi | restituisce 201 Created")
    void testCrea_DatiValidi_Restituisce201Created() {
        when(edizioneService.crea(any())).thenReturn(new EdizioneResponse());
        ResponseEntity<EdizioneResponse> response = edizioneController.crea(
                EdizioneRequest.builder().nome("C").annoAccademico("24")
                        .stato(StatoEdizione.ATTIVA).build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("elimina | edizione esistente | restituisce 204 No Content")
    void testElimina_EdizioneEsistente_Restituisce204NoContent() {
        doNothing().when(edizioneService).elimina(1L);
        assertEquals(HttpStatus.NO_CONTENT, edizioneController.elimina(1L).getStatusCode());
    }

    @Test
    @DisplayName("iscriviStudente | studente valido | restituisce 201 Created")
    void testIscriviStudente_StudenteValido_Restituisce201Created() {
        when(edizioneService.iscriviStudente(anyLong(), any()))
                .thenReturn(new IscrizioneEdizioneResponse());
        ResponseEntity<IscrizioneEdizioneResponse> response =
                edizioneController.iscriviStudente(1L, new IscrizioneRequest(5L));

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("assegnaDocente | docente e modulo validi | restituisce 201 Created")
    void testAssegnaDocente_DocenteEModuloValidi_Restituisce201Created() {
        when(edizioneService.assegnaDocente(anyLong(), any()))
                .thenReturn(new DocenteModuloResponse());
        ResponseEntity<DocenteModuloResponse> response =
                edizioneController.assegnaDocente(1L,
                        DocenteModuloRequest.builder().docenteId(1L).moduloId(1L).oreAssegnate(40).build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("aggiorna | dati validi | restituisce 200 OK")
    void testAggiorna_DatiValidi_Restituisce200Ok() {
        when(edizioneService.aggiorna(anyLong(), any())).thenReturn(new EdizioneResponse());
        assertEquals(HttpStatus.OK, edizioneController.aggiorna(1L, new EdizioneRequest()).getStatusCode());
    }

    @Test
    @DisplayName("endpoint secondari | edizione esistente | tutti restituiscono 200 OK")
    void testEndpointSecondari_EdizioneEsistente_TuttiRestituiscono200Ok() {
        when(edizioneService.ottieniModuli(1L)).thenReturn(List.of());
        when(edizioneService.ottieniIscrizioni(1L)).thenReturn(List.of());
        when(edizioneService.ottieniAssignments(1L)).thenReturn(List.of());
        when(edizioneService.aggiornaOreAssegnate(anyLong(), anyLong(), any()))
                .thenReturn(new DocenteModuloResponse());
        when(edizioneService.ottieniStudentiEdizione(1L)).thenReturn(List.of());
        when(edizioneService.ottieniDocentiConOre(1L)).thenReturn(List.of());

        assertEquals(HttpStatus.OK, edizioneController.ottieniModuli(1L).getStatusCode());
        assertEquals(HttpStatus.OK, edizioneController.ottieniIscrizioni(1L).getStatusCode());
        assertEquals(HttpStatus.OK, edizioneController.ottieniAssignments(1L).getStatusCode());
        assertEquals(HttpStatus.OK, edizioneController.aggiornaOreAssegnate(
                1L, 2L, AggiornaMontOreRequest.builder().oreAssegnate(30).build()).getStatusCode());
        assertEquals(HttpStatus.OK, edizioneController.ottieniStudentiEdizione(1L).getStatusCode());
        assertEquals(HttpStatus.OK, edizioneController.ottieniDocentiConOre(1L).getStatusCode());
    }
}
