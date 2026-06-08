package it.its_register.backend.controller;

import it.its_register.backend.dto.request.FinanziamentoRequest;
import it.its_register.backend.dto.response.FinanziamentoResponse;
import it.its_register.backend.model.EnteFinanziamento;
import it.its_register.backend.service.definition.FinanziamentoService;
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
import static org.mockito.Mockito.doNothing;
import static org.mockito.Mockito.when;

/**
 * Unit test per FinanziamentoController: verifica CRUD completo dei finanziamenti.
 */
@ExtendWith(MockitoExtension.class)
class FinanziamentoControllerTest {

    @Mock private FinanziamentoService finanziamentoService;
    @InjectMocks private FinanziamentoController finanziamentoController;

    @Test
    @DisplayName("ottieni | nessun filtro | restituisce 200 OK con lista finanziamenti")
    void testOttieni_NessunFiltro_Restituisce200OkConListaFinanziamenti() {
        when(finanziamentoService.ottieniTutti()).thenReturn(List.of());

        assertEquals(HttpStatus.OK, finanziamentoController.ottieni().getStatusCode());
    }

    @Test
    @DisplayName("crea | dati finanziamento validi | restituisce 201 Created")
    void testCrea_DatiFinanziamentoValidi_Restituisce201Created() {
        when(finanziamentoService.crea(any())).thenReturn(new FinanziamentoResponse());

        var response = finanziamentoController.crea(FinanziamentoRequest.builder()
                .codiceBando("FSE-001")
                .anno(2024)
                .ente(EnteFinanziamento.FSE)
                .build());

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
    }

    @Test
    @DisplayName("aggiorna | finanziamento esistente | restituisce 200 OK")
    void testAggiorna_FinanziamentoEsistente_Restituisce200Ok() {
        when(finanziamentoService.aggiorna(any(), any())).thenReturn(new FinanziamentoResponse());

        assertEquals(HttpStatus.OK,
                finanziamentoController.aggiorna(1L, new FinanziamentoRequest()).getStatusCode());
    }

    @Test
    @DisplayName("elimina | finanziamento esistente | restituisce 204 No Content")
    void testElimina_FinanziamentoEsistente_Restituisce204NoContent() {
        doNothing().when(finanziamentoService).elimina(1L);

        assertEquals(HttpStatus.NO_CONTENT, finanziamentoController.elimina(1L).getStatusCode());
    }
}
