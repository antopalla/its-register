package it.its_register.backend.service;

import it.its_register.backend.dto.request.EdizioneRequest;
import it.its_register.backend.dto.request.IscrizioneRequest;
import it.its_register.backend.dto.request.AggiornaMontOreRequest;
import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.*;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.EdizioneServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class EdizioneServiceImplTest {

    @Mock private EdizioneRepository           edizioneRepository;
    @Mock private FinanziamentoRepository      finanziamentoRepository;
    @Mock private StudenteRepository           studenteRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock private ModuloRepository             moduloRepository;
    @Mock private DocenteModuloRepository      docenteModuloRepository;
    @Mock private UtenteRepository             utenteRepository;
    @Mock private EdizioneMapper               edizioneMapper;
    @Mock private IscrizioneEdizioneMapper     iscrizioneMapper;
    @Mock private DocenteModuloMapper          docenteModuloMapper;
    @Mock private ModuloMapper                 moduloMapper;
    @Mock private StudenteMapper               studenteMapper;
    @Mock private CurrentUserService           currentUserService;

    @InjectMocks
    private EdizioneServiceImpl edizioneService;

    @BeforeEach
    void setUp() {}

    @Test
    @DisplayName("crea | edizione creata correttamente")
    void testCrea_Success_OperazioneRiuscita() throws Exception {
        // setup
        when(edizioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(edizioneMapper.toDto(any())).thenReturn(new EdizioneResponse());

        EdizioneRequest request = EdizioneRequest.builder()
                .nome("Corso 2024").annoAccademico("2024/2025")
                .stato(StatoEdizione.ATTIVA).build();

        // call
        edizioneService.crea(request);

        // assert
        verify(edizioneRepository).save(any());
    }

    @Test
    @DisplayName("crea | con finanziamento associato")
    void testCrea_ConFinanziamento_EdizioneConFinanziamentoCreataCorrettamente() throws Exception {
        // setup
        Finanziamento fin = Finanziamento.builder().id(1L).build();
        when(finanziamentoRepository.findById(1L)).thenReturn(Optional.of(fin));
        when(edizioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(edizioneMapper.toDto(any())).thenReturn(new EdizioneResponse());

        EdizioneRequest request = EdizioneRequest.builder()
                .nome("Corso").annoAccademico("2024").stato(StatoEdizione.ATTIVA)
                .finanziamentoId(1L).build();

        // call
        edizioneService.crea(request);

        // assert
        verify(finanziamentoRepository).findById(1L);
        verify(edizioneRepository).save(argThat(e -> e.getFinanziamento() != null));
    }

    @Test
    @DisplayName("elimina | edizione non trovata lancia ResourceNotFoundException")
    void testElimina_NonTrovata_LanciaResourceNotFoundException() {
        // setup
        when(edizioneRepository.existsById(99L)).thenReturn(false);

        // call + assert
        assertThrows(ResourceNotFoundException.class, () -> edizioneService.elimina(99L));
    }

    @Test
    @DisplayName("iscriviStudente | studente già iscritto lancia ConflictException")
    void testIscriviStudente_GiaIscritto_LanciaConflictException() {
        // setup
        Edizione edizione = Edizione.builder().id(1L).build();
        Studente studente = new Studente(); studente.setId(5L);
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(utenteRepository.findById(5L)).thenReturn(Optional.of(studente));
        IscrizioneEdizione esistente = IscrizioneEdizione.builder()
                .stato(StatoIscrizione.ATTIVA).build();
        when(iscrizioneRepository.findByStudenteIdAndStato(5L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.of(esistente));

        // call + assert
        assertThrows(ConflictException.class,
                () -> edizioneService.iscriviStudente(1L, new IscrizioneRequest(5L)));
    }

    @Test
    @DisplayName("iscriviStudente | nuova iscrizione creata in stato ATTIVA")
    void testIscriviStudente_Success_OperazioneRiuscita() throws Exception {
        // setup
        Edizione edizione = Edizione.builder().id(1L).build();
        Studente studente = new Studente(); studente.setId(5L);
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(utenteRepository.findById(5L)).thenReturn(Optional.of(studente));
        when(iscrizioneRepository.findByStudenteIdAndStato(5L, StatoIscrizione.ATTIVA))
                .thenReturn(Optional.empty());
        when(iscrizioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(iscrizioneMapper.toDto(any())).thenReturn(null);

        // call
        edizioneService.iscriviStudente(1L, new IscrizioneRequest(5L));

        // assert
        verify(iscrizioneRepository).save(argThat(i -> i.getStato() == StatoIscrizione.ATTIVA));
    }

     @Test
     @DisplayName("ottieniTutte | lista edizioni restituita")
     void testOttieniTutte_NessunFiltro_ListaEdizioniRestituita() {
         // setup
         when(edizioneRepository.findAll()).thenReturn(List.of());
         when(edizioneMapper.toDtoList(any())).thenReturn(List.of());

         // call + assert
         assertNotNull(edizioneService.ottieniTutte());
     }

     @Test
     @DisplayName("ottieniModuli | lista moduli dell'edizione restituita")
     void testOttieniModuli_Success_OperazioneRiuscita() {
         // setup — edizione deve esistere
         Edizione edizione = Edizione.builder().id(1L).nome("Test").build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(docenteModuloRepository.findByEdizioneId(1L)).thenReturn(List.of());
         when(moduloMapper.toDtoList(any())).thenReturn(List.of());

         // call + assert
         assertNotNull(edizioneService.ottieniModuli(1L));
     }

     @Test
     @DisplayName("ottieniIscrizioni | lista iscrizioni dell'edizione restituita")
     void testOttieniIscrizioni_Success_OperazioneRiuscita() {
         // setup — edizione deve esistere
         Edizione edizione = Edizione.builder().id(1L).nome("Test").build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(iscrizioneRepository.findByEdizioneId(1L)).thenReturn(List.of());
         when(iscrizioneMapper.toDtoList(any())).thenReturn(List.of());

         // call + assert
         assertNotNull(edizioneService.ottieniIscrizioni(1L));
     }

     @Test
     @DisplayName("ottieniAssignments | lista assegnazioni docenti restituita")
     void testOttieniAssignments_Success_OperazioneRiuscita() {
         // setup — edizione deve esistere
         Edizione edizione = Edizione.builder().id(1L).nome("Test").build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(docenteModuloRepository.findByEdizioneId(1L)).thenReturn(List.of());
         when(docenteModuloMapper.toDtoList(any())).thenReturn(List.of());

         // call + assert
         assertNotNull(edizioneService.ottieniAssignments(1L));
     }

     @Test
     @DisplayName("ottieniTutte | filtro per DOCENTE restituisce solo proprie edizioni")
     void testOttieniTutte_ByDocente_ListaEdizioniDocenteRestituita() {
         // setup — docente ha solo edizioni proprie
         when(currentUserService.getCurrentUserRole()).thenReturn("DOCENTE");
         when(currentUserService.getCurrentUserId()).thenReturn(4L);
         when(docenteModuloRepository.findByDocenteId(4L)).thenReturn(List.of());
         when(edizioneMapper.toDto(any())).thenReturn(new EdizioneResponse());

         // call
         assertNotNull(edizioneService.ottieniTutte());
         verify(docenteModuloRepository).findByDocenteId(4L);
     }

     @Test
     @DisplayName("aggiornaOreAssegnate | assignment trovato → ore aggiornate")
     void testAggiornaOreAssegnate_Success_OperazioneRiuscita() {
         // setup
         Docente docente = new Docente(); docente.setId(4L);
         Modulo modulo = Modulo.builder().id(1L).build();
         DocenteModulo assignment = DocenteModulo.builder()
                 .id(10L).docente(docente).modulo(modulo).oreAssegnate(40).build();
         when(docenteModuloRepository.findByIdAndEdizioneId(10L, 1L))
                 .thenReturn(Optional.of(assignment));
         when(docenteModuloRepository.save(assignment)).thenReturn(assignment);
         when(docenteModuloMapper.toDto(assignment)).thenReturn(new it.its_register.backend.dto.response.DocenteModuloResponse());

         // call
         edizioneService.aggiornaOreAssegnate(1L, 10L,
                 it.its_register.backend.dto.request.AggiornaMontOreRequest.builder()
                         .oreAssegnate(50).build());

         // assert
         assertEquals(50, assignment.getOreAssegnate());
         verify(docenteModuloRepository).save(assignment);
     }

     @Test
     @DisplayName("ottieniStudentiEdizione | studenti iscritti ATTIVI restituiti")
     void testOttieniStudentiEdizione_Success_OperazioneRiuscita() {
         // setup
         Edizione edizione = Edizione.builder().id(1L).build();
         Studente studente = new Studente(); studente.setId(5L);
         IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                 .studente(studente).stato(StatoIscrizione.ATTIVA).build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(iscrizioneRepository.findByEdizioneId(1L)).thenReturn(List.of(iscrizione));
         when(studenteMapper.toDtoList(any())).thenReturn(List.of(new it.its_register.backend.dto.response.UtenteResponse()));

         // call
         var result = edizioneService.ottieniStudentiEdizione(1L);

         // assert
         assertNotNull(result);
         assertEquals(1, result.size());
     }

     @Test
     @DisplayName("elimina | edizione non trovata → ResourceNotFoundException")
     void testElimina_NotFound_LanciaResourceNotFoundException() {
         // setup
         when(edizioneRepository.findById(99L)).thenReturn(Optional.empty());

         // call + assert
         assertThrows(it.its_register.backend.exception.ResourceNotFoundException.class,
                 () -> edizioneService.elimina(99L));
     }

     @Test
     @DisplayName("ottieniDocentiConOre | lista docenti con ore raggruppata")
     void testOttieniDocentiConOre_Success_OperazioneRiuscita() {
         // setup
         Edizione edizione = Edizione.builder().id(1L).build();
         Docente docente = new Docente(); docente.setId(4L);
         docente.setNome("D"); docente.setCognome("T"); docente.setEmail("d@test.it");
         DocenteModulo dm = DocenteModulo.builder()
                 .docente(docente).oreAssegnate(40).build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(docenteModuloRepository.findByEdizioneId(1L)).thenReturn(List.of(dm));

         // call
         var result = edizioneService.ottieniDocentiConOre(1L);

         // assert
         assertNotNull(result);
         assertEquals(1, result.size());
         assertEquals(40, result.get(0).getTotaleOre());
     }

     @Test
     @DisplayName("ottieniModuli | docente vede solo i moduli assegnati")
     void testOttieniModuli_Docente_ListaModuliDocenteRestituita() {
         Edizione edizione = Edizione.builder().id(1L).build();
         Modulo modulo = Modulo.builder().id(8L).build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(currentUserService.getCurrentUserRole()).thenReturn("DOCENTE");
         when(currentUserService.getCurrentUserId()).thenReturn(77L);
         when(docenteModuloRepository.findModuliByEdizioneIdAndDocenteId(1L, 77L)).thenReturn(List.of(modulo));
         when(moduloMapper.toDto(modulo)).thenReturn(new ModuloResponse());

         assertEquals(1, edizioneService.ottieniModuli(1L).size());
         verify(docenteModuloRepository).findModuliByEdizioneIdAndDocenteId(1L, 77L);
     }

     @Test
     @DisplayName("ottieniModuli | admin usa tutti i moduli dell'edizione")
     void testOttieniModuli_Admin_ListaModuliAdminRestituita() {
         Edizione edizione = Edizione.builder().id(1L).build();
         Modulo modulo = Modulo.builder().id(8L).build();
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(currentUserService.getCurrentUserRole()).thenReturn("ADMIN");
         when(docenteModuloRepository.findModuliByEdizioneId(1L)).thenReturn(List.of(modulo));
         when(moduloMapper.toDto(modulo)).thenReturn(new ModuloResponse());

         assertEquals(1, edizioneService.ottieniModuli(1L).size());
         verify(docenteModuloRepository).findModuliByEdizioneId(1L);
     }

     @Test
     @DisplayName("aggiornaOreAssegnate | assignment non trovato")
     void testAggiornaOreAssegnate_NotFound_LanciaResourceNotFoundException() {
         when(docenteModuloRepository.findByIdAndEdizioneId(12L, 1L)).thenReturn(Optional.empty());

         assertThrows(ResourceNotFoundException.class,
                 () -> edizioneService.aggiornaOreAssegnate(1L, 12L,
                         AggiornaMontOreRequest.builder().oreAssegnate(10).build()));
     }

     @Test
     @DisplayName("ottieniStudentiEdizione | filtra le iscrizioni non attive")
     void testOttieniStudentiEdizione_FiltraSoloAttivi_SoloStudentiAttiviRestituiti() {
         Edizione edizione = Edizione.builder().id(1L).build();
         Studente studenteAttivo = new Studente();
         studenteAttivo.setId(5L);
         Studente studenteRitirato = new Studente();
         studenteRitirato.setId(6L);
         when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
         when(iscrizioneRepository.findByEdizioneId(1L)).thenReturn(List.of(
                 IscrizioneEdizione.builder().studente(studenteAttivo).stato(StatoIscrizione.ATTIVA).build(),
                 IscrizioneEdizione.builder().studente(studenteRitirato).stato(StatoIscrizione.RITIRATO).build()));
         when(studenteMapper.toDtoList(argThat(list -> list.size() == 1
                 && ((Studente) list.get(0)).getId().equals(5L))))
                 .thenReturn(List.of(new UtenteResponse()));

         assertEquals(1, edizioneService.ottieniStudentiEdizione(1L).size());
     }

     @Test
     @DisplayName("elimina | edizione esistente viene cancellata")
     void testElimina_Success_OperazioneRiuscita() {
         when(edizioneRepository.existsById(3L)).thenReturn(true);

         edizioneService.elimina(3L);

         verify(edizioneRepository).deleteById(3L);
     }
 }
