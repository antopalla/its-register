package it.its_register.backend.controller;

import it.its_register.backend.dto.request.CircolareRequest;
import it.its_register.backend.dto.response.CircolareResponse;
import it.its_register.backend.model.Priorita;
import it.its_register.backend.service.definition.CircolareService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

/**
 * Unit test per CircolareController: verifica pubblicazione e lettura delle circolari.
 */
@ExtendWith(MockitoExtension.class)
class CircolareControllerTest {

    @Mock private CircolareService circolareService;
    @InjectMocks private CircolareController circolareController;

    @Test
    @DisplayName("pubblica | dati circolare validi | restituisce 201 Created")
    void testPubblica_DatiCircolareValidi_Restituisce201Created() {
        when(circolareService.pubblica(any())).thenReturn(new CircolareResponse());

        CircolareRequest request = CircolareRequest.builder()
                .titolo("T")
                .corpo("C")
                .priorita(Priorita.NORMALE)
                .destinatari(List.of())
                .build();

        assertEquals(HttpStatus.CREATED, circolareController.pubblica(request).getStatusCode());
    }

    @Test
    @DisplayName("ottieni | utente autenticato | restituisce 200 OK con circolari visibili")
    void testOttieni_UtenteAutenticato_Restituisce200OkConCircolariVisibili() {
        when(circolareService.ottieniVisibili()).thenReturn(List.of());
        assertEquals(HttpStatus.OK, circolareController.ottieni().getStatusCode());
    }
}
