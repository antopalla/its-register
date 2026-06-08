package it.its_register.backend.controller;

import it.its_register.backend.dto.request.AziendaRequest;
import it.its_register.backend.dto.response.AziendaDetailResponse;
import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.service.definition.AziendaService;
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
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.when;

/**
 * Unit test per AziendaController: verifica CRUD completo e dettaglio azienda.
 */
@ExtendWith(MockitoExtension.class)
class AziendaControllerTest {

    @Mock private AziendaService aziendaService;
    @InjectMocks private AziendaController aziendaController;

    @Test
    @DisplayName("CRUD azienda | operazioni valide | tutti gli endpoint restituiscono status attesi")
    void testCrudAzienda_OperazioniValide_TuttiGliEndpointRestituisconoStatusAttesi() {
        when(aziendaService.ottieniTutte()).thenReturn(List.of());
        when(aziendaService.crea(any())).thenReturn(new AziendaResponse());
        when(aziendaService.aggiorna(anyLong(), any())).thenReturn(new AziendaResponse());

        assertEquals(HttpStatus.OK, aziendaController.ottieni().getStatusCode());
        assertEquals(HttpStatus.CREATED, aziendaController.crea(new AziendaRequest()).getStatusCode());
        assertEquals(HttpStatus.OK, aziendaController.aggiorna(1L, new AziendaRequest()).getStatusCode());

        doNothing().when(aziendaService).elimina(1L);
        assertEquals(HttpStatus.NO_CONTENT, aziendaController.elimina(1L).getStatusCode());
    }

    @Test
    @DisplayName("ottieniDettaglio | azienda esistente | restituisce 200 OK")
    void testOttieniDettaglio_AziendaEsistente_Restituisce200Ok() {
        when(aziendaService.ottieniDettaglio(1L)).thenReturn(new AziendaDetailResponse());
        assertEquals(HttpStatus.OK, aziendaController.ottieniDettaglio(1L).getStatusCode());
    }
}
