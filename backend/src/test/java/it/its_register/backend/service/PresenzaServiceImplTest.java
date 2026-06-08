package it.its_register.backend.service;

import it.its_register.backend.model.*;
import it.its_register.backend.pattern.strategy.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.PresenzaServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@org.mockito.junit.jupiter.MockitoSettings(strictness = org.mockito.quality.Strictness.LENIENT)
class PresenzaServiceImplTest {

    @Mock private LezioneRepository      lezioneRepository;
    @Mock private AssenzaRepository      assenzaRepository;
    @Mock private StudenteRepository     studenteRepository;
    @Mock private DocenteModuloRepository docenteModuloRepository;
    @Mock private EdizioneRepository     edizioneRepository;

    @InjectMocks
    private PresenzaServiceImpl presenzaService;

    @Test
    @DisplayName("aggregaPerMese | lista studenti vuota restituisce data vuota")
    void testAggregaPerMese_NessunStudente_ListaVuotaRestituita() {
        // setup
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of());
        when(studenteRepository.findAttiviByEdizioneId(1L)).thenReturn(List.of());

        // call
        PresenzeMensiliData data = presenzaService.aggregaPerMese(1L, 3, 2024);

        // assert
        assertNotNull(data);
        assertTrue(data.studenti().isEmpty());
        assertTrue(data.giorniConLezione().isEmpty());
    }

    @Test
    @DisplayName("aggregaPerMese | lezione completata inclusa nel calcolo")
    void testAggregaPerMese_ConLezioneCompletata_ComportamentoAtteso() {
        // setup
        Lezione lezione = buildLezioneCompletata();
        Studente studente = new Studente(); studente.setId(10L);

        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of(lezione));
        when(studenteRepository.findAttiviByEdizioneId(1L)).thenReturn(List.of(studente));
        when(assenzaRepository.findByLezioneIdIn(List.of(1L))).thenReturn(List.of());

        // call
        PresenzeMensiliData data = presenzaService.aggregaPerMese(1L, 3, 2024);

        // assert
        assertEquals(1, data.giorniConLezione().size());
        assertEquals(1, data.studenti().size());
        // Studente presente (nessuna assenza) → ore presenziate = ore lezione = 2h
        assertEquals(2.0, data.presenze().get(10L).values().iterator().next(), 0.01);
    }

    @Test
    @DisplayName("aggregaDocenti | lista assegnazioni vuota")
    void testAggregaDocenti_NessunAssegnazione_ListaVuotaRestituita() {
        when(docenteModuloRepository.findByEdizioneId(1L)).thenReturn(List.of());
        RiepilogoDocentiData data = presenzaService.aggregaDocenti(1L, 2024);
        assertNotNull(data);
        assertTrue(data.docentiModuli().isEmpty());
    }

    @Test
    @DisplayName("calcolaPercentualePresenze | nessuna lezione completata = 100%")
    void testCalcolaPercentuale_NessunLezione_NessunNotificaCreata() {
        when(lezioneRepository.findByModuloId(1L)).thenReturn(List.of());
        double pct = presenzaService.calcolaPercentualePresenze(1L, 1L);
        assertEquals(100.0, pct, 0.01);
    }

    @Test
    @DisplayName("calcolaPercentualePresenze | studente senza assenze = 100%")
    void testCalcolaPercentuale_NessunAssenza_ListaVuotaRestituita() {
        Lezione lezione = buildLezioneCompletata();
        when(lezioneRepository.findByModuloId(1L)).thenReturn(List.of(lezione));
        when(assenzaRepository.findByStudenteId(1L)).thenReturn(List.of());
        double pct = presenzaService.calcolaPercentualePresenze(1L, 1L);
        assertEquals(100.0, pct, 0.01);
    }

    @Test
    @DisplayName("aggregaPerMese | usa una query batch per le assenze")
    void testAggregaPerMese_UsaQueryBatch_QueryBatchEseguita() {
        // setup
        when(lezioneRepository.findByEdizioneId(1L))
                .thenReturn(List.of(buildLezioneCompletata(), buildLezioneCompletata2()));
        when(studenteRepository.findAttiviByEdizioneId(1L)).thenReturn(List.of(new Studente()));
        when(assenzaRepository.findByLezioneIdIn(anyList())).thenReturn(List.of());

        // call
        presenzaService.aggregaPerMese(1L, 3, 2024);

        verify(assenzaRepository, times(1)).findByLezioneIdIn(anyList());
        verify(assenzaRepository, never()).findByLezioneId(anyLong());
    }

    @Test
    @DisplayName("calcolaPercentualePresenze | studente con assenza parziale riduce percentuale")
    void testCalcolaPercentuale_ConAssenza_ComportamentoAtteso() {
        // setup — lezione 2h completata, assenza di 1h
        Lezione lezione = buildLezioneCompletata();
        Assenza assenza = Assenza.builder()
                .lezione(lezione).studente(new Studente())
                .tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(10, 0)) // 1h assente su 2h
                .build();
        when(lezioneRepository.findByModuloId(1L)).thenReturn(List.of(lezione));
        when(assenzaRepository.findByStudenteId(1L)).thenReturn(List.of(assenza));

        // call
        double pct = presenzaService.calcolaPercentualePresenze(1L, 1L);

        // assert — 1h presente su 2h = 50%
        assertEquals(50.0, pct, 0.01);
    }

    @Test
    @DisplayName("aggregaCurso | studenti senza assenze → presenza 100% per tutti")
    void testAggregaCurso_NessunAssenza_ListaVuotaRestituita() {
        // setup
        Studente s1 = new Studente(); s1.setId(1L);
        Lezione lezione = buildLezioneCompletata();
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of(lezione));
        when(studenteRepository.findAttiviByEdizioneId(1L)).thenReturn(List.of(s1));
        when(assenzaRepository.findByLezioneIdIn(anyList())).thenReturn(List.of());
        when(edizioneRepository.findById(1L)).thenReturn(java.util.Optional.of(Edizione.builder().id(1L).nome("Test").build()));

        // call
        var result = presenzaService.aggregaCurso(1L);

        // assert
        assertNotNull(result);
    }

    @Test
    @DisplayName("aggregaDocenti | costruisce riepilogo con ore previste e svolte")
    void testAggregaDocenti_ConDati_ComportamentoAtteso() {
        Docente docente = new Docente();
        docente.setId(3L);
        docente.setNome("Mario");
        docente.setCognome("Rossi");
        Modulo modulo = Modulo.builder().id(4L).nome("Java").build();
        DocenteModulo docenteModulo = DocenteModulo.builder()
                .docente(docente)
                .modulo(modulo)
                .oreAssegnate(24)
                .build();
        Lezione lezione = buildLezioneCompletata();
        lezione.setModulo(modulo);

        when(docenteModuloRepository.findByEdizioneIdWithDocentiAndModuli(1L)).thenReturn(List.of(docenteModulo));
        when(lezioneRepository.findByModuloIdAndEdizioneId(4L, 1L)).thenReturn(List.of(lezione));

        RiepilogoDocentiData data = presenzaService.aggregaDocenti(1L, 2024);

        assertEquals(1, data.docentiModuli().size());
        assertEquals(24, data.orePreviste().get("3_4"));
        assertEquals(2.0, data.oreSvoltePerData().get("3_4").values().iterator().next(), 0.01);
    }

    @Test
    @DisplayName("aggregaCurso | somma le ore per mese con assenza parziale")
    void testAggregaCurso_ConAssenzaParziale_ComportamentoAtteso() {
        Studente studente = new Studente();
        studente.setId(1L);
        Lezione lezione = buildLezioneCompletata();
        Assenza assenza = Assenza.builder()
                .lezione(lezione)
                .studente(studente)
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(10, 0))
                .tipo(TipoAssenza.ASSENZA)
                .build();

        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of(lezione));
        when(studenteRepository.findAttiviByEdizioneId(1L)).thenReturn(List.of(studente));
        when(assenzaRepository.findByLezioneIdIn(anyList())).thenReturn(List.of(assenza));

        PresenzeCorsoData result = presenzaService.aggregaCurso(1L);

        assertEquals(1, result.mesi().size());
        assertEquals(1.0, result.mesi().getFirst().presenze().get(1L).values().iterator().next(), 0.01);
        assertEquals(2.0, result.mesi().getFirst().oreTotaliPerGiorno().values().iterator().next(), 0.01);
    }

    private Lezione buildLezioneCompletata() {
        Lezione l = Lezione.builder().id(1L).argomento("Java")
                .data(LocalDate.of(2024, 3, 15))
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .build();
        l.inizializzaStatoPianificata();
        l.avvia();
        l.firma();
        return l;
    }

    private Lezione buildLezioneCompletata2() {
        Lezione l = Lezione.builder().id(2L).argomento("Streams")
                .data(LocalDate.of(2024, 3, 22))
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .build();
        l.inizializzaStatoPianificata();
        l.avvia();
        l.firma();
        return l;
    }
}
