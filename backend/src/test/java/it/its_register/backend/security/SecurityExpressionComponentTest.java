package it.its_register.backend.security;

import it.its_register.backend.model.DiarioBordo;
import it.its_register.backend.model.Documento;
import it.its_register.backend.model.Edizione;
import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.Modulo;
import it.its_register.backend.model.StatoStage;
import it.its_register.backend.model.Stage;
import it.its_register.backend.model.StatoDocumento;
import it.its_register.backend.model.TutorAziendale;
import it.its_register.backend.repository.DiarioBordoRepository;
import it.its_register.backend.repository.DocumentoRepository;
import it.its_register.backend.repository.DocenteModuloRepository;
import it.its_register.backend.repository.IscrizioneEdizioneRepository;
import it.its_register.backend.repository.LezioneRepository;
import it.its_register.backend.repository.StageRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per SecurityExpressionComponent: verifica le espressioni di sicurezza
 * usate nelle annotazioni @PreAuthorize dei controller.
 */
@ExtendWith(MockitoExtension.class)
class SecurityExpressionComponentTest {

    @Mock private DiarioBordoRepository  diarioBordoRepository;
    @Mock private StageRepository stageRepository;
    @Mock private DocenteModuloRepository docenteModuloRepository;
    @Mock private LezioneRepository lezioneRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneEdizioneRepository;
    @Mock private DocumentoRepository documentoRepository;

    @InjectMocks
    private SecurityExpressionComponent secComponent;

    private JwtUserPrincipal principal;

    @BeforeEach
    void setUp() {
        setPrincipal(10L, "TUTOR_AZ");
    }

    @Test
    @DisplayName("isTutorOf | tutor aziendale corrente assegnato allo stage | restituisce true")
    void testIsTutorOf_TutorAziendaleCorrenteAssegnatoAlloStage_RestitoisceTrue() {
        TutorAziendale ta = new TutorAziendale();
        ta.setId(10L);

        Stage stage = Stage.builder().tutorAziendale(ta).build();
        DiarioBordo diario = DiarioBordo.builder().id(1L).stage(stage).build();

        when(diarioBordoRepository.findById(1L)).thenReturn(Optional.of(diario));

        assertTrue(secComponent.isTutorOf(1L));
    }

    @Test
    @DisplayName("isTutorOf | tutor aziendale diverso | restituisce false")
    void testIsTutorOf_TutorAziendaleDiverso_RestituisceFalse() {
        TutorAziendale altroTa = new TutorAziendale();
        altroTa.setId(99L);

        Stage stage = Stage.builder().tutorAziendale(altroTa).build();
        DiarioBordo diario = DiarioBordo.builder().id(2L).stage(stage).build();

        when(diarioBordoRepository.findById(2L)).thenReturn(Optional.of(diario));

        assertFalse(secComponent.isTutorOf(2L));
    }

    @Test
    @DisplayName("isTutorOf | diario non trovato | restituisce false")
    void testIsTutorOf_DiarioNonTrovato_RestituisceFalse() {
        when(diarioBordoRepository.findById(99L)).thenReturn(Optional.empty());

        assertFalse(secComponent.isTutorOf(99L));
    }

    @Test
    @DisplayName("isDocenteOfModulo | docente corrente assegnato al modulo | restituisce true")
    void testIsDocenteOfModulo_DocenteCorrenteAssegnatoAlModulo_RestitoisceTrue() {
        setPrincipal(10L, "DOCENTE");
        when(docenteModuloRepository.existsByDocenteIdAndModuloId(10L, 5L)).thenReturn(true);

        assertTrue(secComponent.isDocenteOfModulo(5L));
    }

    @Test
    @DisplayName("isDocenteOfModulo | docente non assegnato al modulo | restituisce false")
    void testIsDocenteOfModulo_DocenteNonAssegnatoAlModulo_RestituisceFalse() {
        setPrincipal(10L, "DOCENTE");
        when(docenteModuloRepository.existsByDocenteIdAndModuloId(10L, 5L)).thenReturn(false);

        assertFalse(secComponent.isDocenteOfModulo(5L));
    }

    @Test
    @DisplayName("isDocenteOfModuloInEdizione | stessa coppia modulo e edizione | restituisce true")
    void testIsDocenteOfModuloInEdizione_StessaCoppiaModuloEEdizione_RestitoisceTrue() {
        setPrincipal(10L, "DOCENTE");
        when(docenteModuloRepository.existsByDocenteIdAndModuloIdAndEdizioneId(10L, 5L, 2L))
                .thenReturn(true);

        assertTrue(secComponent.isDocenteOfModuloInEdizione(5L, 2L));
    }

    @Test
    @DisplayName("isDocenteOfLezione | modulo usato in edizione diversa | restituisce false")
    void testIsDocenteOfLezione_ModuloUsatoInEdizioneDiversa_RestituisceFalse() {
        setPrincipal(10L, "DOCENTE");

        Lezione lezione = Lezione.builder()
                .id(8L)
                .modulo(Modulo.builder().id(5L).build())
                .edizione(Edizione.builder().id(2L).build())
                .build();
        when(lezioneRepository.findById(8L)).thenReturn(Optional.of(lezione));
        when(docenteModuloRepository.existsByDocenteIdAndModuloIdAndEdizioneId(10L, 5L, 2L))
                .thenReturn(false);

        assertFalse(secComponent.isDocenteOfLezione(8L));
    }

    @Test
    @DisplayName("canInsertVoto | studente iscritto a edizione del docente | restituisce true")
    void testCanInsertVoto_StudenteIscrittoAEdizioneDelDocente_RestitoisceTrue() {
        setPrincipal(10L, "DOCENTE");
        when(docenteModuloRepository.findEdizioneIdsByDocenteIdAndModuloId(10L, 5L))
                .thenReturn(List.of(2L, 3L));
        when(iscrizioneEdizioneRepository.existsByStudenteIdAndEdizioneId(7L, 2L)).thenReturn(false);
        when(iscrizioneEdizioneRepository.existsByStudenteIdAndEdizioneId(7L, 3L)).thenReturn(true);

        assertTrue(secComponent.canInsertVoto(5L, 7L));
    }

    @Test
    @DisplayName("isCurrentUser | stesso id dell'utente autenticato | restituisce true")
    void testIsCurrentUser_StessoIdUtenteAutenticato_RestitoisceTrue() {
        setPrincipal(7L, "STUDENTE");

        assertTrue(secComponent.isCurrentUser(7L));
    }

    @Test
    @DisplayName("isCurrentUser | id diverso dall'utente autenticato | restituisce false")
    void testIsCurrentUser_IdDiversoDaUtenteAutenticato_RestituisceFalse() {
        setPrincipal(7L, "STUDENTE");

        assertFalse(secComponent.isCurrentUser(8L));
    }

    @Test
    @DisplayName("canAccessDocumento | docente con lezione propria | restituisce true")
    void testCanAccessDocumento_DocenteConLezionePropria_RestitoisceTrue() {
        setPrincipal(10L, "DOCENTE");

        Lezione lezione = Lezione.builder()
                .id(9L)
                .modulo(Modulo.builder().id(5L).build())
                .edizione(Edizione.builder().id(4L).build())
                .build();
        Documento documento = Documento.builder()
                .id(11L)
                .lezione(lezione)
                .stato(StatoDocumento.DISPONIBILE)
                .build();
        when(documentoRepository.findByIdWithAccessContext(11L)).thenReturn(Optional.of(documento));
        when(lezioneRepository.findById(9L)).thenReturn(Optional.of(lezione));
        when(docenteModuloRepository.existsByDocenteIdAndModuloIdAndEdizioneId(10L, 5L, 4L))
                .thenReturn(true);

        assertTrue(secComponent.canAccessDocumento(11L));
    }

    @Test
    @DisplayName("isTutorOf | nessuna autenticazione nel contesto | restituisce false")
    void testIsTutorOf_NessunAutenticazioneNelContesto_RestituisceFalse() {
        SecurityContextHolder.clearContext();

        assertFalse(secComponent.isTutorOf(1L));
    }

    @Test
    @DisplayName("isTutorOfStage | tutor aziendale assegnato allo stage | restituisce true")
    void testIsTutorOfStage_TutorAziendaleAssegnatoAlloStage_RestitoisceTrue() {
        setPrincipal(3L, "TUTOR_AZ");
        Stage stage = Stage.builder().id(1L).build();
        when(stageRepository.findByIdAndTutorAziendaleId(1L, 3L)).thenReturn(Optional.of(stage));

        assertTrue(secComponent.isTutorOfStage(1L));
    }

    @Test
    @DisplayName("isTutorOfStage | tutor aziendale diverso | restituisce false")
    void testIsTutorOfStage_TutorAziendaleDiverso_RestituisceFalse() {
        setPrincipal(99L, "TUTOR_AZ");
        when(stageRepository.findByIdAndTutorAziendaleId(1L, 99L)).thenReturn(Optional.empty());

        assertFalse(secComponent.isTutorOfStage(1L));
    }

    @Test
    @DisplayName("isCurrentStudentOfActiveStage | studente con stage attivo | restituisce true")
    void testIsCurrentStudentOfActiveStage_StudenteConStageAttivo_RestitoisceTrue() {
        setPrincipal(5L, "STUDENTE");
        Stage stage = Stage.builder().id(1L).stato(StatoStage.ATTIVO).build();
        when(stageRepository.findByIdAndStudenteIdAndStato(1L, 5L, StatoStage.ATTIVO))
                .thenReturn(Optional.of(stage));

        assertTrue(secComponent.isCurrentStudentOfActiveStage(1L));
    }

    @Test
    @DisplayName("canAccessMaterialiLezione | docente assegnato alla lezione | restituisce true")
    void testCanAccessMaterialiLezione_DocenteAssegnatoAllaLezione_RestitoisceTrue() {
        setPrincipal(4L, "DOCENTE");
        Modulo modulo = Modulo.builder().id(1L).build();
        Edizione edizione = Edizione.builder().id(1L).build();
        Lezione lezione = Lezione.builder().id(1L).modulo(modulo).edizione(edizione).build();
        lezione.inizializzaStatoPianificata();
        when(lezioneRepository.findById(1L)).thenReturn(Optional.of(lezione));
        when(docenteModuloRepository.existsByDocenteIdAndModuloIdAndEdizioneId(4L, 1L, 1L))
                .thenReturn(true);

        assertTrue(secComponent.canAccessMaterialiLezione(1L));
    }

    private void setPrincipal(Long id, String ruolo) {
        principal = new JwtUserPrincipal(
                id,
                ruolo.toLowerCase(),
                ruolo,
                ruolo.toLowerCase() + "@test.it",
                List.of(new SimpleGrantedAuthority("ROLE_" + ruolo)));

        SecurityContextHolder.getContext().setAuthentication(
                new UsernamePasswordAuthenticationToken(principal, null, principal.getAuthorities()));
    }
}
