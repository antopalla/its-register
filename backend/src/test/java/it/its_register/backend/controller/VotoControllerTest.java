package it.its_register.backend.controller;

import it.its_register.backend.dto.request.VotoRequest;
import it.its_register.backend.dto.response.VotoResponse;
import it.its_register.backend.model.TipoVoto;
import it.its_register.backend.service.definition.VotoService;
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
import static org.mockito.Mockito.when;

/**
 * Unit test per VotoController: verifica inserimento e lettura dei voti.
 */
@ExtendWith(MockitoExtension.class)
class VotoControllerTest {

    @Mock private VotoService votoService;
    @InjectMocks private VotoController votoController;

    @Test
    @DisplayName("inserisci | dati voto validi | restituisce 201 Created")
    void testInserisci_DatiVotoValidi_Restituisce201Created() {
        when(votoService.inserisci(any())).thenReturn(new VotoResponse());
        ResponseEntity<VotoResponse> response = votoController.inserisci(
                VotoRequest.builder().studenteId(1L).moduloId(1L).valore(8.0).tipo(TipoVoto.FINALE).build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("ottieniPerStudente | studente esistente | restituisce 200 OK con lista voti")
    void testOttieniPerStudente_StudenteEsistente_Restituisce200OkConListaVoti() {
        when(votoService.ottieniPerStudente(1L)).thenReturn(List.of());
        assertEquals(HttpStatus.OK, votoController.ottieniPerStudente(1L).getStatusCode());
    }
}
