package it.its_register.backend.service;

import it.its_register.backend.dto.request.FirmaLezioneRequest;
import it.its_register.backend.dto.request.AssenzaRequest;
import it.its_register.backend.dto.request.LezioneRequest;
import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.LezioneMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.LezioneServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.context.ApplicationEventPublisher;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class LezioneServiceImplTest {

    @Mock private LezioneRepository            lezioneRepository;
    @Mock private ModuloRepository             moduloRepository;
    @Mock private EdizioneRepository           edizioneRepository;
    @Mock private AssenzaRepository            assenzaRepository;
    @Mock private StudenteRepository           studenteRepository;
    @Mock private DocenteModuloRepository      docenteModuloRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock private LezioneMapper                lezioneMapper;
    @Mock private ApplicationEventPublisher    eventPublisher;
    @Mock private CurrentUserService           currentUserService;
    @Mock private it.its_register.backend.mapper.AssenzaMapper assenzaMapper;

    @InjectMocks
    private LezioneServiceImpl lezioneService;

    private Lezione lezione;
    private Studente studente;

    @BeforeEach
    void setUp() {
        lezione = Lezione.builder()
                .id(1L)
                .data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Java 21")
                .build();
        lezione.inizializzaStatoPianificata();

        studente = new Studente();
        studente.setId(10L);
        studente.setNome("Mario");
        studente.setCognome("Rossi");
    }

    @Test
    @DisplayName("avvia | transizione PIANIFICATA → IN_CORSO")
    void testAvvia_Success_OperazioneRiuscita() throws Exception {
        // setup
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        // call
        lezioneService.avvia(1L);

        // assert
        assertEquals(StatoLezioneEnum.IN_CORSO, lezione.getStatoEnum());
        verify(lezioneRepository).save(lezione);
    }

    @Test
    @DisplayName("avvia | lezione non trovata lancia ResourceNotFoundException")
    void testAvvia_NotFound_LanciaResourceNotFoundException() {
        // setup
        when(lezioneRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class, () -> lezioneService.avvia(99L));
    }

    @Test
    @DisplayName("avvia | lezione già IN_CORSO lancia IllegalStateException")
    void testAvvia_GiaInCorso_ComportamentoAtteso() throws Exception {
        // setup — porta a IN_CORSO
        lezione.avvia();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));

        // call + assert — State pattern blocca la transizione
        assertThrows(IllegalStateException.class, () -> lezioneService.avvia(1L));
    }

    @Test
    @DisplayName("avvia | lezione COMPLETATA lancia IllegalStateException")
    void testAvvia_Completata_ComportamentoAtteso() throws Exception {
        // setup — porta a COMPLETATA (PIANIFICATA → IN_CORSO → COMPLETATA)
        lezione.avvia(); // → IN_CORSO
        lezione.firma(); // → COMPLETATA
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));

        // call + assert
        assertThrows(IllegalStateException.class, () -> lezioneService.avvia(1L));
    }

    @Test
    @DisplayName("firma | transizione IN_CORSO → COMPLETATA con assenze")
    void testFirma_ConAssenze_ComportamentoAtteso() throws Exception {
        // setup — porta a IN_CORSO
        lezione.avvia();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(studenteRepository.findById(10L)).thenReturn(Optional.of(studente));
        when(assenzaRepository.save(any(Assenza.class))).thenReturn(new Assenza());
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        AssenzaRequest assenzaReq = AssenzaRequest.builder()
                .studenteId(10L)
                .tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .build();
        FirmaLezioneRequest firmaReq = new FirmaLezioneRequest(List.of(assenzaReq));

        // call
        lezioneService.firma(1L, firmaReq);

        // assert
        assertEquals(StatoLezioneEnum.COMPLETATA, lezione.getStatoEnum());
        verify(assenzaRepository).save(any(Assenza.class));
        // L'evento viene pubblicato dopo il save
        verify(eventPublisher).publishEvent(any());
    }

    @Test
    @DisplayName("firma | lista assenze vuota (tutti presenti) | nessuna assenza persista")
    void testFirma_TuttiPresenti_ComportamentoAtteso() throws Exception {
        // setup
        lezione.avvia();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        // call
        lezioneService.firma(1L, new FirmaLezioneRequest(List.of()));

        // assert — nessuna assenza salvata, nessun evento
        verify(assenzaRepository, never()).save(any());
        verify(eventPublisher, never()).publishEvent(any());
    }

    @Test
    @DisplayName("firma | lezione PIANIFICATA lancia IllegalStateException (non in IN_CORSO)")
    void testFirma_NonInCorso_ComportamentoAtteso() {
        // setup — lezione ancora PIANIFICATA
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));

        // call + assert
        assertThrows(IllegalStateException.class,
                () -> lezioneService.firma(1L, new FirmaLezioneRequest(List.of())));
    }

    @Test
    @DisplayName("modifica | lezione COMPLETATA lancia IllegalStateException")
    void testModifica_Completata_ComportamentoAtteso() throws Exception {
        // setup
        lezione.avvia();
        lezione.firma();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));

        // call + assert
        assertThrows(IllegalStateException.class,
                () -> lezioneService.aggiorna(1L, any()));
    }

    // ----------------------------------------------------------------
    // mie() — percorso STUDENTE
    // ----------------------------------------------------------------

    @Test
    @DisplayName("mie | ruolo STUDENTE restituisce lezioni dell'edizione iscritta")
    void testMie_RuoloStudente_RestituisceLezioniEdizione() {
        // setup
        when(currentUserService.getCurrentUserRole()).thenReturn("STUDENTE");
        when(currentUserService.getCurrentUserId()).thenReturn(5L);

        Edizione edizione = Edizione.builder().id(1L).build();
        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .id(10L)
                .edizione(edizione)
                .stato(StatoIscrizione.ATTIVA)
                .build();
        when(iscrizioneRepository.findByStudenteIdAndStato(5L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.of(iscrizione));
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of(lezione));
        when(lezioneMapper.toDtoList(List.of(lezione))).thenReturn(List.of(new LezioneResponse()));

        // call
        List<LezioneResponse> result = lezioneService.mie();

        // assert
        assertEquals(1, result.size());
        verify(lezioneRepository).findByEdizioneId(1L);
        verify(docenteModuloRepository, never()).findByDocenteId(any());
    }

    // ----------------------------------------------------------------
    // mie() — percorso DOCENTE
    // ----------------------------------------------------------------

    @Test
    @DisplayName("mie | ruolo DOCENTE restituisce solo lezioni gia scoped per assegnazione")
    void testMie_RuoloDocente_RestituisceLezioniAssegnate() {
        // setup
        when(currentUserService.getCurrentUserRole()).thenReturn("DOCENTE");
        when(currentUserService.getCurrentUserId()).thenReturn(4L);

        when(lezioneRepository.findScopedByDocenteId(4L)).thenReturn(List.of(lezione));
        when(lezioneMapper.toDtoList(List.of(lezione))).thenReturn(List.of(new LezioneResponse()));

        // call
        List<LezioneResponse> result = lezioneService.mie();

        // assert
        assertEquals(1, result.size());
        verify(lezioneRepository).findScopedByDocenteId(4L);
        verify(docenteModuloRepository, never()).findByDocenteId(any());
    }

    // ----------------------------------------------------------------
    // firma() — registraAssenza con più studenti
    // ----------------------------------------------------------------

    @Test
    @DisplayName("firma | 2 studenti assenti | assenzaRepository.save chiamato 2 volte")
    void testFirma_DueAssenze_SalvaEntrambi() throws Exception {
        // setup — porta lezione a IN_CORSO
        lezione.avvia();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        Studente studente2 = new Studente();
        studente2.setId(11L);
        studente2.setNome("Luigi");
        studente2.setCognome("Bianchi");

        when(studenteRepository.findById(10L)).thenReturn(Optional.of(studente));
        when(studenteRepository.findById(11L)).thenReturn(Optional.of(studente2));
        when(assenzaRepository.save(any(Assenza.class))).thenReturn(new Assenza());

        AssenzaRequest req1 = AssenzaRequest.builder()
                .studenteId(10L).tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0)).build();
        AssenzaRequest req2 = AssenzaRequest.builder()
                .studenteId(11L).tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0)).build();
        FirmaLezioneRequest firmaReq = new FirmaLezioneRequest(List.of(req1, req2));

        // call
        lezioneService.firma(1L, firmaReq);

        // assert — 2 salvataggi assenze, 2 eventi pubblicati
        verify(assenzaRepository, times(2)).save(any(Assenza.class));
        verify(eventPublisher, times(2)).publishEvent(any());
    }

    @Test
    @DisplayName("aggiorna | lezione PIANIFICATA aggiornata correttamente")
    void testAggiorna_LezionePianificata_Success() {
        // setup
        Edizione edizione = Edizione.builder().id(1L).build();
        lezione.setEdizione(edizione);
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.existsOverlapExcluding(anyLong(), any(), any(), any(), anyLong()))
                .thenReturn(false);
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        // call
        lezioneService.aggiorna(1L, it.its_register.backend.dto.request.LezioneRequest.builder()
                .moduloId(1L).edizioneId(1L).data(java.time.LocalDate.now())
                .orarioInizio(LocalTime.of(10, 0)).orarioFine(LocalTime.of(12, 0))
                .argomento("Aggiornato").build());

        // assert
        assertEquals("Aggiornato", lezione.getArgomento());
        verify(lezioneRepository).save(lezione);
    }

    @Test
    @DisplayName("elimina | lezione PIANIFICATA eliminata correttamente")
    void testElimina_LezionePianificata_Success() {
        // setup
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));

        // call
        lezioneService.elimina(1L);

        // assert
        verify(lezioneRepository).delete(lezione);
    }

    @Test
    @DisplayName("elimina | lezione non trovata → ResourceNotFoundException")
    void testElimina_NonTrovata_LanciaResourceNotFoundException() {
        // setup
        when(lezioneRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(it.its_register.backend.exception.ResourceNotFoundException.class,
                () -> lezioneService.elimina(99L));
    }

    @Test
    @DisplayName("aggiornaArgomento | lezione IN_CORSO aggiorna argomento direttamente")
    void testAggiornaArgomento_Success_OperazioneRiuscita() {
        // setup
        lezione.avvia(); // PIANIFICATA → IN_CORSO
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        // call
        lezioneService.aggiornaArgomento(1L, "Nuovo Argomento", "esercizi 1");

        // assert
        assertEquals("Nuovo Argomento", lezione.getArgomento());
        verify(lezioneRepository).save(lezione);
    }

    @Test
    @DisplayName("ottieniPerEdizione | delega al repository e mappa a DTO")
    void testOttieniPerEdizione_Success_OperazioneRiuscita() {
        // setup
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of(lezione));
        when(lezioneMapper.toDtoList(any())).thenReturn(List.of(new LezioneResponse()));

        // call + assert
        assertNotNull(lezioneService.ottieniPerEdizione(1L));
        verify(lezioneRepository).findByEdizioneId(1L);
    }

    @Test
    @DisplayName("statisticheLezioni | edizioni attive → conteggi corretti per stato")
    void testStatisticheLezioni_ConLezioni_ComportamentoAtteso() {
        // setup
        Edizione edizione = Edizione.builder().id(1L).build();
        when(edizioneRepository.findByStato(StatoEdizione.ATTIVA)).thenReturn(List.of(edizione));

        // 2 PIANIFICATE, 1 IN_CORSO, 1 COMPLETATA
        Lezione p1 = buildLezione(1L, StatoLezioneEnum.PIANIFICATA);
        Lezione p2 = buildLezione(2L, StatoLezioneEnum.PIANIFICATA);
        Lezione ic = buildLezione(3L, StatoLezioneEnum.IN_CORSO);
        Lezione cp = buildLezione(4L, StatoLezioneEnum.COMPLETATA);
        when(lezioneRepository.findByEdizioneIdIn(List.of(1L)))
                .thenReturn(List.of(p1, p2, ic, cp));

        // call
        var stats = lezioneService.statisticheLezioni();

        // assert
        assertEquals(2L, stats.getPianificate());
        assertEquals(1L, stats.getInCorso());
        assertEquals(1L, stats.getCompletate());
    }

    @Test
    @DisplayName("statisticheLezioni | nessuna edizione attiva → zeri")
    void testStatisticheLezioni_NessunEdizione_ListaVuotaRestituita() {
        // setup
        when(edizioneRepository.findByStato(StatoEdizione.ATTIVA)).thenReturn(List.of());

        // call
        var stats = lezioneService.statisticheLezioni();

        // assert
        assertEquals(0L, stats.getPianificate());
        assertEquals(0L, stats.getInCorso());
        assertEquals(0L, stats.getCompletate());
    }

    @Test
    @DisplayName("ottieniAssenzePerLezione | lezione trovata → lista assenze")
    void testOttieniAssenzePerLezione_Success_OperazioneRiuscita() {
        // setup
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(assenzaRepository.findByLezioneId(1L)).thenReturn(List.of());
        when(assenzaMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(lezioneService.ottieniAssenzePerLezione(1L));
    }

    @Test
    @DisplayName("crea | tutor imposta tutor e CF sulla lezione")
    void testCrea_Tutor_ImpostaTutorECf() {
        Modulo modulo = Modulo.builder().id(1L).nome("Java").oreTotali(40).build();
        Edizione edizione = Edizione.builder().id(1L).build();
        Tutor tutor = new Tutor();
        tutor.setId(20L);
        tutor.setCf("RSSMRA80A01H501U");

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(docenteModuloRepository.existsByEdizioneIdAndModuloId(1L, 1L)).thenReturn(true);
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L)).thenReturn(List.of());
        when(lezioneRepository.existsOverlap(1L, lezione.getData(), LocalTime.of(9, 0), LocalTime.of(11, 0)))
                .thenReturn(false);
        when(currentUserService.getCurrentUser()).thenReturn(tutor);
        when(lezioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(lezioneMapper.toDto(any())).thenReturn(new LezioneResponse());

        lezioneService.crea(LezioneRequest.builder()
                .moduloId(1L)
                .edizioneId(1L)
                .data(lezione.getData())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Nuova")
                .build());

        verify(lezioneRepository).save(argThat(saved ->
                saved.getTutore() == tutor && "RSSMRA80A01H501U".equals(saved.getCfTutor())));
    }

    @Test
    @DisplayName("crea | tutor senza modulo associato lancia eccezione")
    void testCrea_Tutor_ModuloNonAssociato() {
        Modulo modulo = Modulo.builder().id(1L).oreTotali(40).build();
        Edizione edizione = Edizione.builder().id(1L).build();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(docenteModuloRepository.existsByEdizioneIdAndModuloId(1L, 1L)).thenReturn(false);

        assertThrows(ForbiddenException.class, () -> lezioneService.crea(LezioneRequest.builder()
                .moduloId(1L)
                .edizioneId(1L)
                .data(lezione.getData())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Nuova")
                .build()));
    }

    @Test
    @DisplayName("crea | modulo non trovato lancia eccezione")
    void testCrea_ModuloNonTrovato_LanciaResourceNotFoundException() {
        when(moduloRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> lezioneService.crea(LezioneRequest.builder()
                .moduloId(99L)
                .edizioneId(1L)
                .data(lezione.getData())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Nuova")
                .build()));
    }

    @Test
    @DisplayName("crea | edizione non trovata lancia eccezione")
    void testCrea_EdizioneNonTrovata_LanciaResourceNotFoundException() {
        when(moduloRepository.findById(1L)).thenReturn(Optional.of(Modulo.builder().id(1L).oreTotali(40).build()));
        when(edizioneRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> lezioneService.crea(LezioneRequest.builder()
                .moduloId(1L)
                .edizioneId(99L)
                .data(lezione.getData())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Nuova")
                .build()));
    }

    @Test
    @DisplayName("crea | ore modulo esaurite lancia eccezione")
    void testCrea_OreEsaurite_ComportamentoAtteso() {
        Modulo modulo = Modulo.builder().id(1L).nome("Java").oreTotali(2).build();
        Edizione edizione = Edizione.builder().id(1L).build();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(currentUserService.getCurrentUserRole()).thenReturn("ADMIN");
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L))
                .thenReturn(List.of(buildLezione(7L, StatoLezioneEnum.COMPLETATA)));

        assertThrows(ValidationException.class, () -> lezioneService.crea(LezioneRequest.builder()
                .moduloId(1L)
                .edizioneId(1L)
                .data(lezione.getData())
                .orarioInizio(LocalTime.of(12, 0))
                .orarioFine(LocalTime.of(13, 0))
                .argomento("Nuova")
                .build()));
    }

    @Test
    @DisplayName("crea | sovrapposizione oraria lancia eccezione")
    void testCrea_Overlap_ComportamentoAtteso() {
        Modulo modulo = Modulo.builder().id(1L).oreTotali(40).build();
        Edizione edizione = Edizione.builder().id(1L).build();

        when(moduloRepository.findById(1L)).thenReturn(Optional.of(modulo));
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(currentUserService.getCurrentUserRole()).thenReturn("ADMIN");
        when(lezioneRepository.findByModuloIdAndEdizioneId(1L, 1L)).thenReturn(List.of());
        when(lezioneRepository.existsOverlap(1L, lezione.getData(), LocalTime.of(9, 0), LocalTime.of(11, 0)))
                .thenReturn(true);

        assertThrows(ValidationException.class, () -> lezioneService.crea(LezioneRequest.builder()
                .moduloId(1L)
                .edizioneId(1L)
                .data(lezione.getData())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Nuova")
                .build()));
    }

    @Test
    @DisplayName("aggiorna | sovrapposizione oraria lancia eccezione")
    void testAggiorna_Overlap_ComportamentoAtteso() {
        Edizione edizione = Edizione.builder().id(1L).build();
        lezione.setEdizione(edizione);
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(lezioneRepository.existsOverlapExcluding(anyLong(), any(), any(), any(), anyLong()))
                .thenReturn(true);

        assertThrows(ValidationException.class, () -> lezioneService.aggiorna(1L,
                LezioneRequest.builder()
                        .moduloId(1L)
                        .edizioneId(1L)
                        .data(lezione.getData())
                        .orarioInizio(LocalTime.of(10, 0))
                        .orarioFine(LocalTime.of(12, 0))
                        .argomento("Aggiornato")
                        .build()));
    }

    @Test
    @DisplayName("avvia | tutor imposta tutor e CF")
    void testAvvia_Tutor_ImpostaTutorECf() {
        Tutor tutor = new Tutor();
        tutor.setCf("RSSMRA80A01H501U");
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(currentUserService.getCurrentUser()).thenReturn(tutor);
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        lezioneService.avvia(1L);

        assertEquals(tutor, lezione.getTutore());
        assertEquals("RSSMRA80A01H501U", lezione.getCfTutor());
    }

    @Test
    @DisplayName("firma | tutor imposta tutor e usa orari di default")
    void testFirma_Tutor_DefaultOrariAssenza() {
        Tutor tutor = new Tutor();
        tutor.setCf("RSSMRA80A01H501U");
        lezione.avvia();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(currentUserService.getCurrentUser()).thenReturn(tutor);
        when(lezioneRepository.save(lezione)).thenReturn(lezione);
        when(studenteRepository.findById(10L)).thenReturn(Optional.of(studente));
        when(assenzaRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(lezioneMapper.toDto(lezione)).thenReturn(new LezioneResponse());

        lezioneService.firma(1L, new FirmaLezioneRequest(List.of(AssenzaRequest.builder()
                .studenteId(10L)
                .tipo(TipoAssenza.ASSENZA)
                .note("assenza")
                .build())));

        verify(assenzaRepository).save(argThat(assenza ->
                assenza.getOrarioInizio().equals(lezione.getOrarioInizio())
                        && assenza.getOrarioFine().equals(lezione.getOrarioFine())));
        assertEquals(tutor, lezione.getTutore());
        assertEquals("RSSMRA80A01H501U", lezione.getCfTutor());
    }

    @Test
    @DisplayName("mie | studente arricchisce le ore di assenza personali")
    void testMie_Studente_OreAssenzaPersonali() {
        when(currentUserService.getCurrentUserRole()).thenReturn("STUDENTE");
        when(currentUserService.getCurrentUserId()).thenReturn(5L);

        Edizione edizione = Edizione.builder().id(1L).build();
        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .edizione(edizione)
                .stato(StatoIscrizione.ATTIVA)
                .build();
        LezioneResponse response = new LezioneResponse();
        response.setId(1L);

        when(iscrizioneRepository.findByStudenteIdAndStato(5L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.of(iscrizione));
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of(lezione));
        when(lezioneMapper.toDtoList(List.of(lezione))).thenReturn(List.of(response));
        when(assenzaRepository.calcolaOrePerLezioneStudente(5L, 1L))
                .thenReturn(java.util.List.<Object[]>of(new Object[]{1L, 1.5}));

        List<LezioneResponse> result = lezioneService.mie();

        assertEquals(1.5, result.getFirst().getOreAssenzaPersonale());
    }

    @Test
    @DisplayName("mie | studente senza iscrizione attiva lancia eccezione")
    void testMie_Studente_SenzaIscrizione() {
        when(currentUserService.getCurrentUserRole()).thenReturn("STUDENTE");
        when(currentUserService.getCurrentUserId()).thenReturn(5L);
        when(iscrizioneRepository.findByStudenteIdAndStato(5L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> lezioneService.mie());
    }

    @Test
    @DisplayName("mie | ruolo non ammesso lancia eccezione")
    void testMie_RuoloNonAmmesso_ComportamentoAtteso() {
        when(currentUserService.getCurrentUserRole()).thenReturn("ADMIN");
        when(currentUserService.getCurrentUserId()).thenReturn(1L);

        assertThrows(ForbiddenException.class, () -> lezioneService.mie());
    }

    @Test
    @DisplayName("ottieniAssenzePerLezione | lezione non trovata")
    void testOttieniAssenzePerLezione_NonTrovata_LanciaResourceNotFoundException() {
        when(lezioneRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class,
                () -> lezioneService.ottieniAssenzePerLezione(99L));
    }

    private Lezione buildLezione(Long id, StatoLezioneEnum stato) {
        Lezione l = Lezione.builder().id(id).argomento("Test")
                .data(java.time.LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0))
                .statoEnum(stato).build();
        l.inizializzaStatoPianificata();
        if (stato == StatoLezioneEnum.IN_CORSO || stato == StatoLezioneEnum.COMPLETATA) l.avvia();
        if (stato == StatoLezioneEnum.COMPLETATA) l.firma();
        return l;
    }
}
