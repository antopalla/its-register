package it.its_register.backend.controller;

import it.its_register.backend.dto.request.FirmaLezioneRequest;
import it.its_register.backend.dto.request.ArgomentoRequest;
import it.its_register.backend.dto.request.LezioneRequest;
import it.its_register.backend.dto.response.AssenzaResponse;
import it.its_register.backend.dto.response.LezioniStatsResponse;
import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.service.definition.LezioneService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per LezioneController: verifica tutti gli endpoint di gestione lezioni.
 */
@ExtendWith(MockitoExtension.class)
class LezioneControllerTest {

    @Mock  private LezioneService    lezioneService;
    @InjectMocks private LezioneController lezioneController;

    @Test
    @DisplayName("avvia | lezione pianificata | restituisce 200 OK con stato IN_CORSO")
    void testAvvia_LezionePianificata_Restituisce200OkConStatoInCorso() throws Exception {
        LezioneResponse resp = LezioneResponse.builder().id(1L).stato("IN_CORSO").build();
        when(lezioneService.avvia(1L)).thenReturn(resp);

        ResponseEntity<LezioneResponse> result = lezioneController.avvia(1L);

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals("IN_CORSO", result.getBody().getStato());
    }

    @Test
    @DisplayName("firma | lezione in corso | restituisce 200 OK con stato COMPLETATA")
    void testFirma_LezioneInCorso_Restituisce200OkConStatoCompletata() throws Exception {
        LezioneResponse resp = LezioneResponse.builder().id(1L).stato("COMPLETATA").build();
        when(lezioneService.firma(eq(1L), any())).thenReturn(resp);

        ResponseEntity<LezioneResponse> result = lezioneController.firma(
                1L, new FirmaLezioneRequest(List.of()));

        assertEquals(HttpStatus.OK, result.getStatusCode());
        assertEquals("COMPLETATA", result.getBody().getStato());
    }

    @Test
    @DisplayName("elimina | lezione esistente | restituisce 204 No Content")
    void testElimina_LezioneEsistente_Restituisce204NoContent() throws Exception {
        doNothing().when(lezioneService).elimina(1L);

        ResponseEntity<Void> result = lezioneController.elimina(1L);

        assertEquals(HttpStatus.NO_CONTENT, result.getStatusCode());
        verify(lezioneService).elimina(1L);
    }

    @Test
    @DisplayName("ottieni | edizione esistente | restituisce 200 OK con lista lezioni")
    void testOttieni_EdizioneEsistente_Restituisce200OkConListaLezioni() {
        when(lezioneService.ottieniPerEdizione(1L)).thenReturn(List.of());
        assertEquals(HttpStatus.OK, lezioneController.ottieni(1L).getStatusCode());
    }

    @Test
    @DisplayName("statistiche | nessun filtro | restituisce 200 OK con statistiche")
    void testStatistiche_NessunFiltro_Restituisce200OkConStatistiche() {
        when(lezioneService.statisticheLezioni()).thenReturn(new LezioniStatsResponse(1L, 2L, 3L));
        assertEquals(HttpStatus.OK, lezioneController.statistiche().getStatusCode());
    }

    @Test
    @DisplayName("mie | docente autenticato | restituisce 200 OK con lezioni proprie")
    void testMie_DocenteAutenticato_Restituisce200OkConLezioniProprie() {
        when(lezioneService.mie()).thenReturn(List.of());
        assertEquals(HttpStatus.OK, lezioneController.mie().getStatusCode());
    }

    @Test
    @DisplayName("crea | dati lezione validi | restituisce 201 Created")
    void testCrea_DatiLezioneValidi_Restituisce201Created() {
        when(lezioneService.crea(any())).thenReturn(new LezioneResponse());
        ResponseEntity<LezioneResponse> result = lezioneController.crea(LezioneRequest.builder()
                .edizioneId(1L)
                .moduloId(2L)
                .argomento("Argomento")
                .build());

        assertEquals(HttpStatus.CREATED, result.getStatusCode());
    }

    @Test
    @DisplayName("aggiorna | lezione esistente | restituisce 200 OK")
    void testAggiorna_LezioneEsistente_Restituisce200Ok() {
        when(lezioneService.aggiorna(eq(1L), any())).thenReturn(new LezioneResponse());
        assertEquals(HttpStatus.OK, lezioneController.aggiorna(1L, LezioneRequest.builder()
                .edizioneId(1L)
                .moduloId(2L)
                .argomento("Nuovo")
                .build()).getStatusCode());
    }

    @Test
    @DisplayName("assenzePerLezione | lezione completata | restituisce 200 OK con assenze")
    void testAssenzePerLezione_LezioneCompletata_Restituisce200OkConAssenze() {
        when(lezioneService.ottieniAssenzePerLezione(1L)).thenReturn(List.of(new AssenzaResponse()));
        assertEquals(HttpStatus.OK, lezioneController.assenzePerLezione(1L).getStatusCode());
    }

    @Test
    @DisplayName("aggiornaArgomento | lezione pianificata | restituisce 200 OK")
    void testAggiornaArgomento_LezionePianificata_Restituisce200Ok() {
        when(lezioneService.aggiornaArgomento(1L, "Arg", "Esercizi")).thenReturn(new LezioneResponse());
        assertEquals(HttpStatus.OK, lezioneController.aggiornaArgomento(
                1L, new ArgomentoRequest("Arg", "Esercizi")).getStatusCode());
    }
}
