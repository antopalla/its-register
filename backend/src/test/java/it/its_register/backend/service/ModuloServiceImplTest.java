package it.its_register.backend.service;

import it.its_register.backend.dto.request.ModuloRequest;
import it.its_register.backend.dto.response.GateValutazioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.ValutazioneAulaPreviewResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.ModuloMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.pattern.template.SchedaStudenteGenerator;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.PresenzaService;
import it.its_register.backend.service.impl.ModuloServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Test unitari per ModuloServiceImpl: CRUD, gate valutazione, anteprima aula.
 */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class ModuloServiceImplTest {

    @Mock private ModuloRepository                  moduloRepository;
    @Mock private ModuloMapper                      moduloMapper;
    @Mock private LezioneRepository                 lezioneRepository;
    @Mock private DocenteModuloRepository           docenteModuloRepository;
    @Mock private IscrizioneEdizioneRepository      iscrizioneEdizioneRepository;
    @Mock private VotoRepository                    votoRepository;
    @Mock private PresenzaService                   presenzaService;
    @Mock private SchedaStudenteGenerator           schedaStudenteGenerator;

    @InjectMocks
    private ModuloServiceImpl moduloService;

    // ===== ottieniTutti =====

    @Test
    @DisplayName("ottieniTutti | lista moduli restituita dal repository")
    void testOttieniTutti_RestituitaLista_ListaModuliRestituita() {
        // setup
        Modulo m = Modulo.builder().id(1L).nome("Java 21").oreTotali(40).build();
        when(moduloRepository.findAll()).thenReturn(List.of(m));
        when(moduloMapper.toDtoList(any())).thenReturn(List.of(new ModuloResponse()));

        // call
        var result = moduloService.ottieniTutti();

        // assert
        assertNotNull(result);
        assertEquals(1, result.size());
        verify(moduloRepository).findAll();
    }

    // ===== crea =====

    @Test
    @DisplayName("crea | modulo salvato con riutilizzabile=true e DTO restituito")
    void testCrea_Success_OperazioneRiuscita() {
        // setup
        when(moduloRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(moduloMapper.toDto(any())).thenReturn(new ModuloResponse());
        ModuloRequest req = ModuloRequest.builder()
                .nome("Python").oreTotali(30).descrizione("Corso Python").build();

        // call
        ModuloResponse result = moduloService.crea(req);

        // assert
        assertNotNull(result);
        verify(moduloRepository).save(argThat(m -> m.isRiutilizzabile() && "Python".equals(m.getNome())));
    }

    // ===== aggiorna =====

    @Test
    @DisplayName("aggiorna | modulo esistente aggiornato correttamente")
    void testAggiorna_Success_OperazioneRiuscita() {
        // setup
        Modulo modulo = Modulo.builder().id(1L).nome("Java").oreTotali(40).build();
        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(moduloRepository.save(modulo)).thenReturn(modulo);
        when(moduloMapper.toDto(modulo)).thenReturn(new ModuloResponse());

        // call
        ModuloResponse result = moduloService.aggiorna(1L,
                ModuloRequest.builder().nome("Java 21").oreTotali(50).build());

        // assert
        assertNotNull(result);
        assertEquals("Java 21", modulo.getNome());
        assertEquals(50, modulo.getOreTotali());
    }

    @Test
    @DisplayName("aggiorna - modulo non trovato | ResourceNotFoundException")
    void testAggiorna_NotFound_LanciaResourceNotFoundException() {
        // setup
        when(moduloRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> moduloService.aggiorna(99L, new ModuloRequest()));
    }

    // ===== elimina =====

    @Test
    @DisplayName("elimina | modulo esistente: rimuove docenti, lezioni, poi modulo")
    void testElimina_CascadeManuale_EntityCorrelateRimosse() {
        // setup
        Modulo m = Modulo.builder().id(1L).build();
        when(moduloRepository.existsById(1L)).thenReturn(true);
        when(lezioneRepository.findByModuloId(1L)).thenReturn(List.of());

        // call
        moduloService.elimina(1L);

        // assert
        verify(docenteModuloRepository).deleteByModuloId(1L);
        verify(lezioneRepository).deleteAll(any());
        verify(moduloRepository).deleteById(1L);
    }

    @Test
    @DisplayName("elimina - modulo non trovato | ResourceNotFoundException")
    void testElimina_NotFound_LanciaResourceNotFoundException() {
        // setup
        when(moduloRepository.existsById(99L)).thenReturn(false);

        // call + assert
        assertThrows(ResourceNotFoundException.class, () -> moduloService.elimina(99L));
    }

    // ===== verificaGateValutazione =====

    @Test
    @DisplayName("verificaGateValutazione - tutte lezioni completate e ore raggiunte | sbloccata=true")
    void testVerificaGate_TutteCompletateEOreSufficienti_GateSuperato() {
        // setup
        Modulo modulo = Modulo.builder().id(1L).oreTotali(2).build(); // 2h = 120 min
        Lezione l1 = Lezione.builder()
                .id(1L).argomento("A").data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0))
                .statoEnum(StatoLezioneEnum.COMPLETATA).build();
        l1.inizializzaStatoPianificata(); l1.avvia(); l1.firma();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L)).thenReturn(List.of(l1));

        // call
        GateValutazioneResponse gate = moduloService.verificaGateValutazione(1L, 1L);

        // assert
        assertTrue(gate.isSbloccata(), "gate deve essere sbloccato: tutte COMPLETATE + ore >= 2");
        assertEquals(2, gate.getOreCompletate());
        assertEquals(2, gate.getOreRichieste());
    }

    @Test
    @DisplayName("verificaGateValutazione - lezioni vuote | sbloccata=false")
    void testVerificaGate_NessunLezione_NonSbloccata() {
        // setup
        Modulo modulo = Modulo.builder().id(1L).oreTotali(4).build();
        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L)).thenReturn(List.of());

        // call
        GateValutazioneResponse gate = moduloService.verificaGateValutazione(1L, 1L);

        // assert
        assertFalse(gate.isSbloccata(), "senza lezioni il gate non si sblocca");
    }

    @Test
    @DisplayName("verificaGateValutazione - lezione pianificata presente | sbloccata=false")
    void testVerificaGate_LezionePianificata_NonSbloccata() {
        // setup
        Modulo modulo = Modulo.builder().id(1L).oreTotali(2).build();
        Lezione completata = Lezione.builder()
                .id(1L).argomento("A").data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0))
                .statoEnum(StatoLezioneEnum.COMPLETATA).build();
        completata.inizializzaStatoPianificata(); completata.avvia(); completata.firma();
        Lezione pianificata = Lezione.builder()
                .id(2L).argomento("B").data(LocalDate.now().plusDays(1))
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0))
                .statoEnum(StatoLezioneEnum.PIANIFICATA).build();
        pianificata.inizializzaStatoPianificata();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L))
                .thenReturn(List.of(completata, pianificata));

        // call
        GateValutazioneResponse gate = moduloService.verificaGateValutazione(1L, 1L);

        // assert
        assertFalse(gate.isSbloccata(), "con lezioni non completate il gate rimane chiuso");
    }

    // ===== ottieniAnteprimaAulaValutazione =====

    @Test
    @DisplayName("ottieniAnteprimaAulaValutazione - studente attivo con voti | risposta con dati")
    void testAnteprimaAula_StudenteConVoti_AnteprimaAulaCorretta() {
        // setup
        Modulo modulo = Modulo.builder().id(1L).nome("Java").oreTotali(40).build();
        Studente studente = new Studente();
        studente.setId(5L); studente.setNome("Mario"); studente.setCognome("Rossi");

        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .id(1L).studente(studente)
                .stato(StatoIscrizione.ATTIVA)
                .edizione(Edizione.builder().id(1L).build()).build();

        Voto votoItinere = Voto.builder().id(1L).valore(27.0).tipo(TipoVoto.IN_ITINERE)
                .data(LocalDate.now()).build();
        Voto votoFinale = Voto.builder().id(2L).valore(30.0).tipo(TipoVoto.FINALE)
                .data(LocalDate.now()).build();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(iscrizioneEdizioneRepository.findByEdizioneId(1L)).thenReturn(List.of(iscrizione));
        when(votoRepository.findByStudenteIdAndModuloId(5L, 1L))
                .thenReturn(List.of(votoItinere, votoFinale));
        when(presenzaService.calcolaPercentualePresenze(5L, 1L)).thenReturn(88.5);

        // call
        ValutazioneAulaPreviewResponse resp = moduloService.ottieniAnteprimaAulaValutazione(1L, 1L);

        // assert
        assertNotNull(resp);
        assertEquals(1, resp.getRows().size());
        assertEquals(27.0, resp.getRows().get(0).getVotoInItinere());
        assertEquals(30.0, resp.getRows().get(0).getVotoFinale());
        assertEquals(88.5, resp.getRows().get(0).getPercentualePresenze());
    }

    @Test
    @DisplayName("ottieniAnteprimaAulaValutazione - modulo non trovato | ResourceNotFoundException")
    void testAnteprimaAula_ModuloNotFound_LanciaResourceNotFoundException() {
        // setup
        when(moduloRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> moduloService.ottieniAnteprimaAulaValutazione(99L, 1L));
    }

    @Test
    @DisplayName("verificaGateValutazione | ore insufficienti")
    void testVerificaGate_OreInsufficienti_GateNonSuperato() {
        Modulo modulo = Modulo.builder().id(1L).oreTotali(4).build();
        Lezione lezione = Lezione.builder()
                .id(1L)
                .data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(10, 0))
                .statoEnum(StatoLezioneEnum.COMPLETATA)
                .build();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L)).thenReturn(List.of(lezione));

        GateValutazioneResponse gate = moduloService.verificaGateValutazione(1L, 1L);

        assertFalse(gate.isSbloccata());
        assertEquals(1, gate.getOreCompletate());
    }

    @Test
    @DisplayName("ottieniAnteprimaAulaValutazione | ignora studenti non attivi")
    void testAnteprimaAula_FiltraNonAttivi_SoloStudentiAttiviInclusi() {
        Modulo modulo = Modulo.builder().id(1L).nome("Java").oreTotali(40).build();
        Studente studenteAttivo = new Studente();
        studenteAttivo.setId(5L);
        studenteAttivo.setNome("Mario");
        studenteAttivo.setCognome("Rossi");
        Studente studenteRitirato = new Studente();
        studenteRitirato.setId(6L);
        studenteRitirato.setNome("Luigi");
        studenteRitirato.setCognome("Verdi");

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(iscrizioneEdizioneRepository.findByEdizioneId(1L)).thenReturn(List.of(
                IscrizioneEdizione.builder().studente(studenteAttivo).stato(StatoIscrizione.ATTIVA).build(),
                IscrizioneEdizione.builder().studente(studenteRitirato).stato(StatoIscrizione.RITIRATO).build()));
        when(votoRepository.findByStudenteIdAndModuloId(5L, 1L)).thenReturn(List.of());
        when(presenzaService.calcolaPercentualePresenze(5L, 1L)).thenReturn(90.0);

        ValutazioneAulaPreviewResponse response = moduloService.ottieniAnteprimaAulaValutazione(1L, 1L);

        assertEquals(1, response.getRows().size());
        assertEquals(5L, response.getRows().get(0).getStudenteId());
    }

    @Test
    @DisplayName("generaSchedaStudentePdf | delegato al generatore | restituisce i byte del PDF")
    void testGeneraSchedaStudentePdf_DelegatoAlGeneratore_RestituisceIByte() {
        byte[] pdfFittizio = new byte[]{0x25, 0x50, 0x44, 0x46}; // %PDF
        when(schedaStudenteGenerator.generate(1L, 2L, 5L)).thenReturn(pdfFittizio);

        byte[] result = moduloService.generaSchedaStudentePdf(1L, 2L, 5L);

        assertNotNull(result);
        assertEquals(4, result.length);
        verify(schedaStudenteGenerator).generate(1L, 2L, 5L);
    }
}
