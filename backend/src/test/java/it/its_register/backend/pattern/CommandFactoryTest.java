package it.its_register.backend.pattern;

import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.model.Edizione;
import it.its_register.backend.model.TipoExport;
import it.its_register.backend.pattern.command.*;
import it.its_register.backend.pattern.strategy.*;
import it.its_register.backend.repository.EdizioneRepository;
import it.its_register.backend.service.definition.LezioneService;
import it.its_register.backend.service.definition.PresenzaService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Test per CommandFactory: verifica la creazione del comando corretto in base al tipo di export.
 */
@ExtendWith(MockitoExtension.class)
class CommandFactoryTest {

    @Mock private PresenzeMensiliXlsxStrategy presenzaStrategy;
    @Mock private RiepilogoDocentiXlsxStrategy riepilogoStrategy;
    @Mock private CalendarioXlsxStrategy calendarioStrategy;
    @Mock private PresenzaService presenzaService;
    @Mock private LezioneService lezioneService;
    @Mock private EdizioneRepository edizioneRepository;

    @InjectMocks
    private CommandFactory commandFactory;

    @BeforeEach
    void setUp() {
        Edizione edizione = Edizione.builder().id(1L).nome("Test Corso")
                .annoAccademico("2024").build();
        when(edizioneRepository.findByIdWithFinanziamento(anyLong()))
                .thenReturn(Optional.of(edizione));
    }

    @Test
    @DisplayName("create | tipo PRESENZE_MENSILI | crea PresenzeMensiliCommand con jobId corretto")
    void testCreate_TipoPresenzeMensili_CreaPresenzeMensiliCommandConJobIdCorretto() {
        ExportRequest request = ExportRequest.builder()
                .tipo(TipoExport.PRESENZE_MENSILI).edizioneId(1L)
                .mese(3).anno(2024).build();

        ExportCommand cmd = commandFactory.create(request, "job-1");

        assertNotNull(cmd);
        assertEquals("job-1", cmd.getJobId());
        assertInstanceOf(PresenzeMensiliCommand.class, cmd);
    }

    @Test
    @DisplayName("create | tipo RIEPILOGO_DOCENTI | crea RiepilogoDocentiCommand con jobId corretto")
    void testCreate_TipoRiepilogoDocenti_CreaRiepilogoDocentiCommandConJobIdCorretto() {
        ExportRequest request = ExportRequest.builder()
                .tipo(TipoExport.RIEPILOGO_DOCENTI).edizioneId(1L).anno(2024).build();

        ExportCommand cmd = commandFactory.create(request, "job-2");

        assertNotNull(cmd);
        assertEquals("job-2", cmd.getJobId());
        assertInstanceOf(RiepilogoDocentiCommand.class, cmd);
    }

    @Test
    @DisplayName("create | tipo CALENDARIO | crea CalendarioCommand con jobId corretto")
    void testCreate_TipoCalendario_CreaCalendarioCommandConJobIdCorretto() {
        ExportRequest request = ExportRequest.builder()
                .tipo(TipoExport.CALENDARIO).edizioneId(1L).build();

        ExportCommand cmd = commandFactory.create(request, "job-3");

        assertNotNull(cmd);
        assertEquals("job-3", cmd.getJobId());
        assertInstanceOf(CalendarioCommand.class, cmd);
    }
}
