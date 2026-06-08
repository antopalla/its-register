package it.its_register.backend.controller;

import it.its_register.backend.dto.request.AggiornaStatoIscrizioneRequest;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.model.StatoIscrizione;
import it.its_register.backend.service.definition.IscrizioneService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/**
 * Unit test per IscrizioneController: verifica l'aggiornamento dello stato iscrizione.
 */
@ExtendWith(MockitoExtension.class)
class IscrizioneControllerTest {

    @Mock private IscrizioneService iscrizioneService;
    @InjectMocks private IscrizioneController iscrizioneController;

    @Test
    @DisplayName("aggiornaStato | stato e motivo validi | restituisce 200 OK")
    void testAggiornaStato_StatoEMotivoValidi_Restituisce200Ok() {
        when(iscrizioneService.aggiornaStato(any(), any())).thenReturn(new IscrizioneEdizioneResponse());

        var response = iscrizioneController.aggiornaStato(
                1L,
                new AggiornaStatoIscrizioneRequest(StatoIscrizione.RITIRATO, "Motivo"));

        assertEquals(HttpStatus.OK, response.getStatusCode());
        verify(iscrizioneService).aggiornaStato(any(), any());
    }
}
