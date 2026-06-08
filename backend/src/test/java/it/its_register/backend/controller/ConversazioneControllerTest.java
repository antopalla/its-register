package it.its_register.backend.controller;

import it.its_register.backend.dto.request.ConversazioneRequest;
import it.its_register.backend.dto.request.PartecipanteRequest;
import it.its_register.backend.dto.response.ConversazioneResponse;
import it.its_register.backend.model.TipoConversazione;
import it.its_register.backend.service.definition.ConversazioneService;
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
 * Unit test per ConversazioneController: verifica CRUD delle conversazioni e aggiunta partecipanti.
 */
@ExtendWith(MockitoExtension.class)
class ConversazioneControllerTest {

    @Mock private ConversazioneService conversazioneService;
    @InjectMocks private ConversazioneController conversazioneController;

    @Test
    @DisplayName("ottieni | utente autenticato | restituisce 200 OK con conversazioni proprie")
    void testOttieni_UtenteAutenticato_Restituisce200OkConConversazioniProprie() {
        when(conversazioneService.ottieniMie()).thenReturn(List.of());
        assertEquals(HttpStatus.OK, conversazioneController.ottieni().getStatusCode());
    }

    @Test
    @DisplayName("crea | dati conversazione validi | restituisce 200 OK")
    void testCrea_DatiConversazioneValidi_Restituisce200Ok() {
        when(conversazioneService.crea(any())).thenReturn(new ConversazioneResponse());
        ResponseEntity<ConversazioneResponse> response = conversazioneController.crea(
                ConversazioneRequest.builder().tipo(TipoConversazione.GRUPPO).build());

        assertEquals(HttpStatus.OK, response.getStatusCode());
    }

    @Test
    @DisplayName("aggiungiPartecipante | utente valido | restituisce 200 OK")
    void testAggiungiPartecipante_UtenteValido_Restituisce200Ok() {
        when(conversazioneService.aggiungiPartecipante(anyLong(), any())).thenReturn(new ConversazioneResponse());
        assertEquals(HttpStatus.OK,
                conversazioneController.aggiungiPartecipante(1L, new PartecipanteRequest(2L)).getStatusCode());
    }

    @Test
    @DisplayName("elimina | conversazione esistente | restituisce 204 No Content")
    void testElimina_ConversazioneEsistente_Restituisce204NoContent() {
        doNothing().when(conversazioneService).elimina(1L);
        assertEquals(HttpStatus.NO_CONTENT, conversazioneController.elimina(1L).getStatusCode());
    }
}
