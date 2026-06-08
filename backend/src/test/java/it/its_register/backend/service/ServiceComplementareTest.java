package it.its_register.backend.service;

import it.its_register.backend.dto.request.AziendaRequest;
import it.its_register.backend.dto.request.DocenteModuloRequest;
import it.its_register.backend.dto.request.EdizioneRequest;
import it.its_register.backend.dto.request.AggiornaStatoIscrizioneRequest;
import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.mapper.*;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.*;
import it.its_register.backend.service.definition.CurrentUserService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Test di copertura complementare per AziendaService, EdizioneService,
 * IscrizioneService e LezioneService.
 */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class ServiceComplementareTest {

    // ===== AziendaService =====
    @Mock AziendaRepository aziendaRepository;
    @Mock AziendaMapper aziendaMapper;
    @InjectMocks AziendaServiceImpl aziendaService;

    @Test
    @DisplayName("crea | dati azienda validi | azienda creata correttamente")
    void testCrea_DatiAziendaValidi_AziendaCreataCorrettamente() throws Exception {
        when(aziendaRepository.existsByPIva(any())).thenReturn(false);
        when(aziendaRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(aziendaMapper.toDto(any())).thenReturn(new AziendaResponse());
        assertNotNull(aziendaService.crea(AziendaRequest.builder()
                .ragioneSociale("Az").pIva("12345678901").build()));
    }

    @Test
    @DisplayName("aggiorna | azienda esistente | azienda aggiornata correttamente")
    void testAggiorna_AziendaEsistente_AziendaAggiornataCorrettamente() throws Exception {
        Azienda a = Azienda.builder().id(1L).build();
        when(aziendaRepository.findById(1L)).thenReturn(Optional.of(a));
        when(aziendaRepository.save(a)).thenReturn(a);
        when(aziendaMapper.toDto(a)).thenReturn(new AziendaResponse());
        assertNotNull(aziendaService.aggiorna(1L, new AziendaRequest()));
    }

    @Test
    @DisplayName("ottieniTutte | nessun filtro | lista aziende restituita")
    void testOttieniTutte_NessunFiltro_ListaAziendeRestituita() {
        when(aziendaRepository.findAll()).thenReturn(List.of());
        when(aziendaMapper.toDtoList(any())).thenReturn(List.of());
        assertNotNull(aziendaService.ottieniTutte());
    }

    // ===== EdizioneService =====
    @Mock EdizioneRepository edizioneRepository;
    @Mock FinanziamentoRepository finanziamentoRepository;
    @Mock StudenteRepository studenteRepository;
    @Mock IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock ModuloRepository moduloRepository;
    @Mock DocenteModuloRepository docenteModuloRepository;
    @Mock UtenteRepository utenteRepository;
    @Mock EdizioneMapper edizioneMapper;
    @Mock IscrizioneEdizioneMapper iscrizioneMapper;
    @Mock DocenteModuloMapper docenteModuloMapper;
    @InjectMocks EdizioneServiceImpl edizioneService;

    @Test
    @DisplayName("aggiorna | edizione esistente | edizione aggiornata correttamente")
    void testAggiorna_EdizioneEsistente_EdizioneAggiornataCorrettamente() throws Exception {
        Edizione e = Edizione.builder().id(1L).build();
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(e));
        when(edizioneRepository.save(e)).thenReturn(e);
        when(edizioneMapper.toDto(e)).thenReturn(new EdizioneResponse());
        assertNotNull(edizioneService.aggiorna(1L, EdizioneRequest.builder()
                .nome("C").annoAccademico("24").stato(StatoEdizione.ATTIVA).build()));
    }

    @Test
    @DisplayName("assegnaDocente | docente e modulo validi | assegnazione creata correttamente")
    void testAssegnaDocente_DocenteEModuloValidi_AssegnazioneCreataCorrettamente() throws Exception {
        Edizione edizione = Edizione.builder().id(1L).build();
        Modulo modulo = Modulo.builder().id(2L).build();
        Docente docente = new Docente(); docente.setId(3L);
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(moduloRepository.findById(2L)).thenReturn(Optional.of(modulo));
        when(utenteRepository.findById(3L)).thenReturn(Optional.of(docente));
        when(docenteModuloRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(docenteModuloMapper.toDto(any())).thenReturn(new DocenteModuloResponse());
        assertNotNull(edizioneService.assegnaDocente(1L,
                DocenteModuloRequest.builder().docenteId(3L).moduloId(2L).oreAssegnate(40).build()));
    }

    // ===== IscrizioneService =====
    @Mock IscrizioneEdizioneMapper iscrizioneMapper2;
    @InjectMocks IscrizioneServiceImpl iscrizioneService;

    @Test
    @DisplayName("aggiornaStato | stato nuovo valido | stato iscrizione aggiornato")
    void testAggiornaStato_StatoNuovoValido_StatoIscrizioneAggiornato() throws Exception {
        Studente s = new Studente(); s.setId(1L);
        Edizione e = Edizione.builder().id(1L).build();
        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .id(10L).studente(s).edizione(e).stato(StatoIscrizione.ATTIVA).build();
        when(iscrizioneRepository.findById(10L)).thenReturn(Optional.of(iscrizione));
        when(iscrizioneRepository.save(iscrizione)).thenReturn(iscrizione);
        when(iscrizioneMapper2.toDto(iscrizione)).thenReturn(null);
        iscrizioneService.aggiornaStato(10L,
                new AggiornaStatoIscrizioneRequest(StatoIscrizione.RITIRATO, "Motivo"));
        assertEquals(StatoIscrizione.RITIRATO, iscrizione.getStato());
    }

    // ===== LezioneService =====
    @Mock LezioneRepository lezioneRepository;
    @Mock AssenzaRepository assenzaRepository;
    @Mock LezioneMapper lezioneMapper;
    @Mock CurrentUserService currentUserService;
    @Mock org.springframework.context.ApplicationEventPublisher eventPublisher;
    @InjectMocks it.its_register.backend.service.impl.LezioneServiceImpl lezioneService;

    @Test
    @DisplayName("crea | dati lezione validi | lezione creata in stato PIANIFICATA")
    void testCrea_DatiLezioneValidi_LezioneCreataInStatoPianificata() throws Exception {
        Modulo m = Modulo.builder().id(1L).oreTotali(40).build();
        Edizione ed = Edizione.builder().id(1L).build();
        when(moduloRepository.findById(1L)).thenReturn(Optional.of(m));
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(ed));
        when(lezioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(lezioneMapper.toDto(any())).thenReturn(null);
        lezioneService.crea(it.its_register.backend.dto.request.LezioneRequest.builder()
                .moduloId(1L).edizioneId(1L).data(LocalDate.now())
                .orarioInizio(java.time.LocalTime.of(9, 0)).orarioFine(java.time.LocalTime.of(11, 0))
                .argomento("Test").build());
        verify(lezioneRepository).save(argThat(l ->
                l.getStatoEnum() == StatoLezioneEnum.PIANIFICATA));
    }

    @Test
    @DisplayName("aggregaCalendario | edizione esistente | CalendarioData restituita")
    void testAggregaCalendario_EdizioneEsistente_CalendarioDataRestituita() {
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of());
        when(moduloRepository.findAll()).thenReturn(List.of());
        var data = lezioneService.aggregaCalendario(1L);
        assertNotNull(data);
    }

    @Test
    @DisplayName("ottieniPerEdizione | edizione esistente | lista lezioni restituita")
    void testOttieniPerEdizione_EdizioneEsistente_ListaLezioniRestituita() {
        when(lezioneRepository.findByEdizioneId(1L)).thenReturn(List.of());
        when(lezioneMapper.toDtoList(any())).thenReturn(List.of());
        assertNotNull(lezioneService.ottieniPerEdizione(1L));
    }
}
