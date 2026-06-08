package it.its_register.backend.controller;

import it.its_register.backend.dto.response.NotificaResponse;
import it.its_register.backend.service.definition.NotificaService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;

/**
 * Unit test per NotificaController: verifica il recupero e la marcatura delle notifiche.
 */
@ExtendWith(MockitoExtension.class)
class NotificaControllerTest {

    @Mock private NotificaService notificaService;
    @InjectMocks private NotificaController notificaController;

    @Test
    @DisplayName("ottieni | utente autenticato | restituisce 200 OK con pagina notifiche")
    void testOttieni_UtenteAutenticato_Restituisce200OkConPaginaNotifiche() {
        var pageable = PageRequest.of(0, 20);
        when(notificaService.ottieniMie(pageable)).thenReturn(new PageImpl<>(List.of()));

        assertEquals(HttpStatus.OK, notificaController.ottieni(pageable).getStatusCode());
    }

    @Test
    @DisplayName("segnaLetta | notifica esistente | restituisce 200 OK")
    void testSegnaLetta_NotificaEsistente_Restituisce200Ok() {
        when(notificaService.segnaLetta(1L)).thenReturn(new NotificaResponse());
        assertEquals(HttpStatus.OK, notificaController.segnaLetta(1L).getStatusCode());
    }
}
