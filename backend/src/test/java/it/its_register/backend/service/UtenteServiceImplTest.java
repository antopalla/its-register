package it.its_register.backend.service;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.*;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.*;
import it.its_register.backend.service.impl.UtenteServiceImpl;
import it.its_register.backend.util.UtenteGenerator;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class UtenteServiceImplTest {

    @Mock private UtenteRepository              utenteRepository;
    @Mock private EdizioneRepository            edizioneRepository;
    @Mock private IscrizioneEdizioneRepository  iscrizioneRepository;
    @Mock private AziendaRepository             aziendaRepository;
    @Mock private AssenzaRepository             assenzaRepository;
    @Mock private UtenteMapper                  utenteMapper;
    @Mock private StudenteMapper                studenteMapper;
    @Mock private DocenteMapper                 docenteMapper;
    @Mock private TutorMapper                   tutorMapper;
    @Mock private TutorAziendaleMapper          tutorAziendaleMapper;
    @Mock private UsernameGeneratorService      usernameGeneratorService;
    @Mock private PasswordGeneratorService      passwordGeneratorService;
    @Mock private CredenzialiService            credenzialiService;
    @Mock private CurrentUserService            currentUserService;
    @Mock private PasswordEncoder               passwordEncoder;
    @Mock private UtenteGenerator utenteGenerator;

    @InjectMocks
    private UtenteServiceImpl utenteService;

    @BeforeEach
    void setUp() {}

    @Test
    @DisplayName("ottieniTutti | restituisce lista utenti attivi")
    void testOttieniTutti_NessunFiltro_ListaUtentiRestituita() {
        // setup
        when(utenteRepository.findByAttivoTrue()).thenReturn(List.of());
        when(utenteMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(utenteService.ottieniTutti());
        verify(utenteRepository).findByAttivoTrue();
    }

    @Test
    @DisplayName("crea | email duplicata lancia ConflictException")
    void testCrea_EmailDuplicata_LanciaConflictException() {
        // setup
        Utente esistente = new Utente();
        when(utenteRepository.findByEmail("dup@test.it")).thenReturn(Optional.of(esistente));

        UtenteRequest request = UtenteRequest.builder()
                .nome("Mario").cognome("Rossi").email("dup@test.it")
                .ruolo(Ruolo.TUTOR).build();

        // call + assert
        assertThrows(ConflictException.class, () -> utenteService.crea(request));
    }

    @Test
    @DisplayName("crea TUTOR | utente creato con credenziali generate")
    void testCrea_Tutor_ComportamentoAtteso() throws Exception {
        // setup
        Tutor tutor = new Tutor();
        tutor.setNome("Mario"); tutor.setCognome("Rossi");
        tutor.setEmail("mario@test.it"); tutor.setUsername("mario.rossi");
        when(utenteRepository.findByEmail(anyString())).thenReturn(Optional.empty());
        when(usernameGeneratorService.genera("Mario", "Rossi")).thenReturn("mario.rossi");
        when(passwordGeneratorService.genera()).thenReturn("TempPass1!");
        when(utenteGenerator.costruisci(any(), eq("mario.rossi"), eq("TempPass1!"))).thenReturn(tutor);
        when(utenteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(credenzialiService.generaFileSingolo(any(), anyString())).thenReturn(null);

        UtenteRequest request = UtenteRequest.builder()
                .nome("Mario").cognome("Rossi").email("mario@test.it")
                .ruolo(Ruolo.TUTOR).build();

        // call
        utenteService.crea(request);

        // assert
        verify(utenteRepository).save(argThat(u -> u instanceof Tutor));
        verify(credenzialiService).generaFileSingolo(any(), eq("TempPass1!"));
    }

    @Test
    @DisplayName("crea STUDENTE | annoCorso default a 1")
    void testCrea_Studente_AnnoCorsoDefault() throws Exception {
        // setup
        Studente studente = new Studente();
        studente.setNome("Stud"); studente.setCognome("Test");
        studente.setEmail("s@test.it"); studente.setUsername("s.test");
        studente.setAnnoCorso(1);
        when(utenteRepository.findByEmail(anyString())).thenReturn(Optional.empty());
        when(usernameGeneratorService.genera(anyString(), anyString())).thenReturn("s.test");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), eq("s.test"), eq("Pass1!"))).thenReturn(studente);
        when(utenteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(credenzialiService.generaFileSingolo(any(), anyString())).thenReturn(null);

        UtenteRequest request = UtenteRequest.builder()
                .nome("Stud").cognome("Test").email("s@test.it")
                .ruolo(Ruolo.STUDENTE).build(); // annoCorso null → default 1

        // call
        utenteService.crea(request);

        // assert
        verify(utenteRepository).save(argThat(u ->
                u instanceof Studente && ((Studente) u).getAnnoCorso() == 1));
    }

    @Test
    @DisplayName("elimina | soft delete imposta attivo=false")
    void testElimina_SoftDelete_ComportamentoAtteso() {
        // setup
        Utente utente = new Utente();
        utente.setId(1L);
        utente.setAttivo(true);
        when(utenteRepository.findById(1L)).thenReturn(Optional.of(utente));
        when(utenteRepository.save(utente)).thenReturn(utente);

        // call
        utenteService.elimina(1L);

        // assert
        assertFalse(utente.isAttivo());
        verify(utenteRepository).save(utente);
    }

    @Test
    @DisplayName("elimina | utente non trovato lancia ResourceNotFoundException")
    void testElimina_NonTrovato_LanciaResourceNotFoundException() {
        // setup
        when(utenteRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class, () -> utenteService.elimina(99L));
    }

    @Test
    @DisplayName("aggiorna | dati aggiornati e DTO restituito")
    void testAggiorna_Success_OperazioneRiuscita() throws Exception {
        // setup — Tutor viene mappato tramite tutorMapper
        Tutor tutor = new Tutor();
        tutor.setId(1L);
        when(utenteRepository.findById(1L)).thenReturn(Optional.of(tutor));
        when(utenteRepository.save(tutor)).thenReturn(tutor);
        when(tutorMapper.toDto(tutor)).thenReturn(new UtenteResponse());

        UtenteRequest request = UtenteRequest.builder()
                .nome("Nuovo").cognome("Cognome").email("new@test.it")
                .ruolo(Ruolo.TUTOR).build();

        // call
        UtenteResponse result = utenteService.aggiorna(1L, request);

        // assert
        assertNotNull(result);
        assertEquals("Nuovo", tutor.getNome());
    }

    @Test
    @DisplayName("crea ADMIN | costruisce l'utente base")
    void testCrea_Admin_ListaModuliAdminRestituita() {
        Utente admin = new Utente();
        admin.setNome("Admin"); admin.setCognome("Test"); admin.setEmail("admin@test.it");
        admin.setUsername("a.test");
        when(utenteRepository.findByEmail(anyString())).thenReturn(Optional.empty());
        when(usernameGeneratorService.genera(anyString(), anyString())).thenReturn("a.test");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), eq("a.test"), eq("Pass1!"))).thenReturn(admin);
        when(utenteRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(credenzialiService.generaFileSingolo(any(), anyString())).thenReturn(null);

        UtenteRequest request = UtenteRequest.builder()
                .nome("Admin").cognome("Test").email("admin@test.it")
                .ruolo(Ruolo.ADMIN).build();

        assertDoesNotThrow(() -> utenteService.crea(request));
        verify(utenteRepository).save(argThat(u -> u.getClass() == Utente.class));
    }

    // ===== Metodi addizionali =====

    @Test
    @DisplayName("ottieniTutti | con paginazione usa findByAttivoTrue(Pageable)")
    void testOttieniTutti_ConPaginazione_ComportamentoAtteso() {
        // setup
        org.springframework.data.domain.Pageable pageable =
                org.springframework.data.domain.PageRequest.of(0, 10);
        org.springframework.data.domain.Page<Utente> page =
                new org.springframework.data.domain.PageImpl<>(List.of());
        when(utenteRepository.findByAttivoTrue(pageable)).thenReturn(page);

        // call + assert
        var result = utenteService.ottieniTutti(pageable);
        assertNotNull(result);
        verify(utenteRepository).findByAttivoTrue(pageable);
    }

    @Test
    @DisplayName("ottieniTuttiInclusoDisattivi | lista con tutti gli utenti (anche disattivi)")
    void testOttieniTuttiInclusoDisattivi_AdminAutenticato_ListaCompletaRestituita() {
        // setup — lista con diversi tipi di utente
        Tutor tutor = new Tutor(); tutor.setId(1L);
        Studente studente = new Studente(); studente.setId(2L);
        studente.setIscrizioni(List.of()); // lista iscrizioni vuota per calcolaOreAssenza
        Docente docente = new Docente(); docente.setId(3L);
        Utente admin = new Utente(); admin.setId(4L);
        when(utenteRepository.findAll()).thenReturn(List.of(tutor, studente, docente, admin));
        when(tutorMapper.toDto(tutor)).thenReturn(new UtenteResponse());
        when(studenteMapper.toDto(studente)).thenReturn(new UtenteResponse());
        when(docenteMapper.toDto(docente)).thenReturn(new UtenteResponse());
        when(utenteMapper.toDto(admin)).thenReturn(new UtenteResponse());

        // call
        var result = utenteService.ottieniTuttiInclusoDisattivi();

        // assert
        assertNotNull(result);
        assertEquals(4, result.size());
    }

    @Test
    @DisplayName("contattiChat | restituisce lista utenti con ruolo chat-compatibile")
    void testContattiChat_UtenteAutenticato_ListaContattiRestituita() {
        // setup — currentUserService restituisce TUTOR
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(currentUserService.getCurrentUserId()).thenReturn(2L);
        when(utenteRepository.findAttiviByTipo(any())).thenReturn(List.of());
        when(utenteMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(utenteService.contattiChat());
    }

    @Test
    @DisplayName("contattiChat | ruolo ADMIN vede tutti i tipi")
    void testContattiChat_Admin_ListaModuliAdminRestituita() {
        // setup
        when(currentUserService.getCurrentUserRole()).thenReturn("ADMIN");
        when(utenteRepository.findAttiviByTipo(any())).thenReturn(List.of());
        when(utenteMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(utenteService.contattiChat());
        // ADMIN vede 5 tipi → findAttiviByTipo chiamato 5 volte
        verify(utenteRepository, times(5)).findAttiviByTipo(any());
    }

    @Test
    @DisplayName("contattiChat | ruolo STUDENTE vede solo TUTOR e TUTOR_AZ")
    void testContattiChat_Studente_ComportamentoAtteso() {
        // setup
        when(currentUserService.getCurrentUserRole()).thenReturn("STUDENTE");
        when(utenteRepository.findAttiviByTipo(any())).thenReturn(List.of());
        when(utenteMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(utenteService.contattiChat());
        verify(utenteRepository, times(2)).findAttiviByTipo(any());
    }

    @Test
    @DisplayName("contattiChat | ruolo DOCENTE vede Admin+Tutor+TutorAz+Docente")
    void testContattiChat_Docente_ListaModuliDocenteRestituita() {
        // setup
        when(currentUserService.getCurrentUserRole()).thenReturn("DOCENTE");
        when(utenteRepository.findAttiviByTipo(any())).thenReturn(List.of());
        when(utenteMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(utenteService.contattiChat());
        verify(utenteRepository, times(4)).findAttiviByTipo(any());
    }

    @Test
    @DisplayName("contattiChat | ruolo TUTOR_AZ vede Admin+Tutor")
    void testContattiChat_TutorAziendale_ComportamentoAtteso() {
        // setup
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR_AZ");
        when(utenteRepository.findAttiviByTipo(any())).thenReturn(List.of());
        when(utenteMapper.toDtoList(any())).thenReturn(List.of());

        // call + assert
        assertNotNull(utenteService.contattiChat());
        verify(utenteRepository, times(2)).findAttiviByTipo(any());
    }

    @Test
    @DisplayName("ottieniTutti | calcola assenze e usa il mapper corretto per ogni ruolo")
    void testOttieniTutti_MappatureComplete_ComportamentoAtteso() {
        Studente studente = new Studente();
        studente.setId(2L);
        Edizione edizione = Edizione.builder().id(10L).build();
        IscrizioneEdizione iscrizioneAttiva = IscrizioneEdizione.builder()
                .edizione(edizione)
                .stato(StatoIscrizione.ATTIVA)
                .build();
        IscrizioneEdizione iscrizioneRitirata = IscrizioneEdizione.builder()
                .edizione(Edizione.builder().id(11L).build())
                .stato(StatoIscrizione.RITIRATO)
                .build();
        studente.setIscrizioni(List.of(iscrizioneAttiva, iscrizioneRitirata));

        Docente docente = new Docente();
        docente.setId(3L);
        Tutor tutor = new Tutor();
        tutor.setId(4L);
        TutorAziendale tutorAziendale = new TutorAziendale();
        tutorAziendale.setId(5L);
        Utente admin = new Utente();
        admin.setId(6L);

        UtenteResponse studenteResponse = new UtenteResponse();
        UtenteResponse docenteResponse = new UtenteResponse();
        UtenteResponse tutorResponse = new UtenteResponse();
        UtenteResponse tutorAzResponse = new UtenteResponse();
        UtenteResponse adminResponse = new UtenteResponse();

        when(utenteRepository.findByAttivoTrue())
                .thenReturn(List.of(studente, docente, tutor, tutorAziendale, admin));
        when(assenzaRepository.calcolaOreTotaliStudente(2L, 10L)).thenReturn(6.5);
        when(studenteMapper.toDto(studente)).thenReturn(studenteResponse);
        when(docenteMapper.toDto(docente)).thenReturn(docenteResponse);
        when(tutorMapper.toDto(tutor)).thenReturn(tutorResponse);
        when(tutorAziendaleMapper.toDto(tutorAziendale)).thenReturn(tutorAzResponse);
        when(utenteMapper.toDto(admin)).thenReturn(adminResponse);

        List<UtenteResponse> result = utenteService.ottieniTutti();

        assertEquals(5, result.size());
        assertEquals(6.5, result.getFirst().getOreAssenza());
        verify(assenzaRepository).calcolaOreTotaliStudente(2L, 10L);
    }

    @Test
    @DisplayName("aggiorna | tutor aziendale aggiorna anche l'azienda")
    void testAggiorna_TutorAziendale_Azienda() {
        TutorAziendale tutorAziendale = new TutorAziendale();
        tutorAziendale.setId(7L);
        Azienda azienda = Azienda.builder().id(12L).ragioneSociale("ACME").build();

        when(utenteRepository.findById(7L)).thenReturn(Optional.of(tutorAziendale));
        when(aziendaRepository.findById(12L)).thenReturn(Optional.of(azienda));
        when(utenteRepository.save(tutorAziendale)).thenReturn(tutorAziendale);
        when(tutorAziendaleMapper.toDto(tutorAziendale)).thenReturn(new UtenteResponse());

        UtenteResponse result = utenteService.aggiorna(7L, UtenteRequest.builder()
                .nome("Tutor")
                .cognome("Aziendale")
                .email("taz@test.it")
                .cf("RSSMRA80A01H501U")
                .telefono("3331234567")
                .aziendaId(12L)
                .ruolo(Ruolo.TUTOR_AZ)
                .build());

        assertNotNull(result);
        assertEquals(azienda, tutorAziendale.getAzienda());
    }

    @Test
    @DisplayName("aggiorna | ADMIN aggiorna i campi base")
    void testAggiorna_Admin_CampiBase() {
        Utente admin = new Utente();
        admin.setId(8L);
        when(utenteRepository.findById(8L)).thenReturn(Optional.of(admin));
        when(utenteRepository.save(admin)).thenReturn(admin);
        when(utenteMapper.toDto(admin)).thenReturn(new UtenteResponse());

        UtenteResponse result = utenteService.aggiorna(8L, UtenteRequest.builder()
                .nome("Admin")
                .cognome("Nuovo")
                .email("admin@test.it")
                .cf("RSSMRA80A01H501U")
                .telefono("3200000000")
                .dataNascita(LocalDate.of(1980, 1, 1))
                .ruolo(Ruolo.ADMIN)
                .build());

        assertNotNull(result);
        assertEquals("RSSMRA80A01H501U", admin.getCf());
        assertEquals("3200000000", admin.getTelefono());
        assertEquals(LocalDate.of(1980, 1, 1), admin.getDataNascita());
    }

    @Test
    @DisplayName("contattiChat | ruolo non riconosciuto lancia eccezione")
    void testContattiChat_RuoloNonRiconosciuto_ComportamentoAtteso() {
        when(currentUserService.getCurrentUserRole()).thenReturn("IGNOTO");

        assertThrows(it.its_register.backend.exception.ForbiddenException.class,
                () -> utenteService.contattiChat());
    }

}
