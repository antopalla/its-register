package it.its_register.backend.controller;

import it.its_register.backend.dto.response.GateValutazioneResponse;
import it.its_register.backend.dto.response.ValutazioneAulaPreviewResponse;
import it.its_register.backend.model.Modulo;
import it.its_register.backend.model.TipoDocumento;
import it.its_register.backend.pattern.template.AbstractDocumentoGenerator;
import it.its_register.backend.pattern.template.DocumentoGenerato;
import it.its_register.backend.pattern.template.ModuloData;
import it.its_register.backend.service.definition.ModuloService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;

import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.when;

/**
 * Unit test per ModuloController: verifica generazione documenti e endpoint di valutazione.
 */
@ExtendWith(MockitoExtension.class)
class ModuloControllerTest {

    @Mock private ModuloService moduloService;
    @InjectMocks private ModuloController moduloController;

    @Test
    @DisplayName("generaDocumento | tipo DICHIARAZIONE con generator registrato | restituisce 200 OK con PDF")
    void testGeneraDocumento_TipoDichiarazioneConGeneratorRegistrato_Restituisce200OkConPdf() {
        AbstractDocumentoGenerator dichiarazioneDocenteGenerator = new AbstractDocumentoGenerator() {
            @Override
            protected ModuloData fetchData(Long moduloId, Long edizioneId) {
                return ModuloData.builder().modulo(Modulo.builder().nome("Java").build()).build();
            }

            @Override
            protected DocumentoGenerato buildDocument(ModuloData data) {
                return DocumentoGenerato.builder()
                        .titolo("Titolo")
                        .sottotitolo("Sottotitolo")
                        .sezione("Sezione", "Contenuto")
                        .build();
            }
        };
        moduloController = new ModuloController(moduloService,
                Map.of("dichiarazioneDocenteGenerator", dichiarazioneDocenteGenerator));

        var response = moduloController.generaDocumento(1L, TipoDocumento.DICHIARAZIONE, 2L);

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertTrue(response.getBody().length > 0);
    }

    @Test
    @DisplayName("generaDocumento | tipi PROGRAMMA e VALUTAZIONE con generator registrati | restituisce 200 OK")
    void testGeneraDocumento_TipiProgrammaEValutazioneConGeneratorRegistrati_Restituisce200Ok() {
        AbstractDocumentoGenerator programmaGenerator = new AbstractDocumentoGenerator() {
            @Override
            protected ModuloData fetchData(Long moduloId, Long edizioneId) {
                return ModuloData.builder().modulo(Modulo.builder().nome("Java").build()).build();
            }

            @Override
            protected DocumentoGenerato buildDocument(ModuloData data) {
                return DocumentoGenerato.builder().titolo("Programma").sezione("A", "B").build();
            }
        };
        AbstractDocumentoGenerator valutazioneGenerator = new AbstractDocumentoGenerator() {
            @Override
            protected ModuloData fetchData(Long moduloId, Long edizioneId) {
                return ModuloData.builder().modulo(Modulo.builder().nome("Java").build()).build();
            }

            @Override
            protected DocumentoGenerato buildDocument(ModuloData data) {
                return DocumentoGenerato.builder().titolo("Valutazione").sezione("A", "B").build();
            }
        };
        moduloController = new ModuloController(moduloService, Map.of(
                "programmaDidatticoGenerator", programmaGenerator,
                "valutazioneAulaGenerator", valutazioneGenerator));

        assertEquals(HttpStatus.OK,
                moduloController.generaDocumento(1L, TipoDocumento.PROGRAMMA_DIDATTICO, 2L).getStatusCode());
        assertEquals(HttpStatus.OK,
                moduloController.generaDocumento(1L, TipoDocumento.VALUTAZIONE_AULA, 2L).getStatusCode());
    }

    @Test
    @DisplayName("generaDocumento | generator non registrato | lancia ResourceNotFoundException")
    void testGeneraDocumento_GeneratorNonRegistrato_LanciaResourceNotFoundException() {
        moduloController = new ModuloController(moduloService, Map.of());

        assertThrows(it.its_register.backend.exception.ResourceNotFoundException.class,
                () -> moduloController.generaDocumento(1L, TipoDocumento.DICHIARAZIONE, 2L));
    }

    @Test
    @DisplayName("endpoint valutazione | modulo e edizione esistenti | tutti restituiscono 200 OK")
    void testEndpointValutazione_ModuloEEdizioneEsistenti_TuttiRestituiscono200Ok() {
        when(moduloService.verificaGateValutazione(1L, 2L)).thenReturn(new GateValutazioneResponse(true, 20, 20));
        when(moduloService.ottieniAnteprimaAulaValutazione(1L, 2L))
                .thenReturn(new ValutazioneAulaPreviewResponse(java.util.List.of(), null));
        when(moduloService.generaSchedaStudentePdf(1L, 2L, 3L)).thenReturn(new byte[]{7, 8});

        assertEquals(HttpStatus.OK, moduloController.verificaGate(1L, 2L).getStatusCode());
        assertEquals(HttpStatus.OK, moduloController.anteprimaAula(1L, 2L).getStatusCode());
        assertEquals(HttpStatus.OK, moduloController.schedaStudentePdf(1L, 2L, 3L).getStatusCode());
    }
}
