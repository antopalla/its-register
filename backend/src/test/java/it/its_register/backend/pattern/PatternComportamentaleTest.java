package it.its_register.backend.pattern;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.pattern.command.PresenzeMensiliCommand;
import it.its_register.backend.pattern.strategy.PresenzeCorsoData;
import it.its_register.backend.pattern.template.AbstractDocumentoGenerator;
import it.its_register.backend.pattern.template.DocumentoGenerato;
import it.its_register.backend.pattern.template.ModuloData;
import it.its_register.backend.service.definition.PresenzaService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;
import java.util.Locale;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.*;

/**
 * Verifica comportamentale del comando di export e del generatore di documenti:
 * delegazione corretta al service e ordine di esecuzione dei passi interni.
 */
@ExtendWith(MockitoExtension.class)
class PatternComportamentaleTest {

    @Test
    @DisplayName("execute | comando presenze mensili | delega a service e serializza il risultato")
    void testExecute_ComandoPresenzeMensili_DelegaAServiceESerializzaRisultato() {
        PresenzaMensiliMockStrategy strategy = mock(PresenzaMensiliMockStrategy.class);
        PresenzaService presenzaService = mock(PresenzaService.class);
        ExportConfig config = new ExportConfig("ITS Volta", 1L, "Corso Java", 3, 2024,
                Locale.ITALIAN, "", "test-job", "");

        PresenzeCorsoData data = new PresenzeCorsoData(List.of(), List.of(), "Tutor Test");
        when(presenzaService.aggregaCurso(1L)).thenReturn(data);
        when(strategy.serialize(eq(data), eq(config))).thenReturn(new byte[]{1, 2, 3});

        PresenzeMensiliCommand cmd = new PresenzeMensiliCommand(strategy, presenzaService, config, 1L, "job-1");
        byte[] result = cmd.execute();

        verify(presenzaService).aggregaCurso(1L);
        verify(strategy).serialize(eq(data), eq(config));
        assertNotNull(result);
        assertTrue(result.length > 0);
    }

    @Test
    @DisplayName("generate | generatore documenti | fetchData eseguito prima di buildDocument")
    void testGenerate_GeneratoreDocumenti_FetchDataEseguitoPrimaDiBuildDocument() {
        TrackingDocumentoGenerator gen = new TrackingDocumentoGenerator();

        byte[] result = gen.generate(1L, 1L);

        assertTrue(gen.fetchDataCallOrder < gen.buildDocumentCallOrder,
                "fetchData deve essere chiamato prima di buildDocument");
        assertNotNull(result);
        assertTrue(result.length > 0, "il PDF prodotto deve essere non vuoto");
    }

    // ===== HELPER =====

    /**
     * Interfaccia usata per il mock di PresenzeMensiliXlsxStrategy,
     * evita problemi di costruzione della classe concreta con @Component.
     */
    interface PresenzaMensiliMockStrategy extends it.its_register.backend.pattern.strategy.ExportStrategy<PresenzeCorsoData> {}

    /**
     * Implementazione concreta di AbstractDocumentoGenerator che registra l'ordine
     * di chiamata dei metodi protetti, per verificare la sequenza di esecuzione.
     */
    static class TrackingDocumentoGenerator extends AbstractDocumentoGenerator {

        int fetchDataCallOrder = -1;
        int buildDocumentCallOrder = -1;
        private int callCounter = 0;

        @Override
        protected ModuloData fetchData(Long moduloId, Long edizioneId) {
            fetchDataCallOrder = callCounter++;
            return ModuloData.builder().build();
        }

        @Override
        protected DocumentoGenerato buildDocument(ModuloData data) {
            buildDocumentCallOrder = callCounter++;
            return DocumentoGenerato.builder()
                    .titolo("Test Documento")
                    .sezione("Sezione Test", "Contenuto test")
                    .build();
        }
    }
}
