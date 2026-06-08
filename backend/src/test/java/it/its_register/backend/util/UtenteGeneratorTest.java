package it.its_register.backend.util;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.AziendaRepository;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.time.LocalDate;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Unit test per UtenteGenerator: verifica la costruzione corretta di ogni sottotipo
 * di Utente (STUDENTE, DOCENTE, TUTOR, TUTOR_AZ, ADMIN) e il default annoCorso per STUDENTE.
 */
@ExtendWith(MockitoExtension.class)
class UtenteGeneratorTest {

    @Mock private AziendaRepository aziendaRepository;
    @Mock private PasswordEncoder   passwordEncoder;

    @InjectMocks
    private UtenteGenerator utenteGenerator;

    @Test
    @DisplayName("costruisci | STUDENTE senza annoCorso | annoCorso defaulta a 1")
    void testCostruisci_StudenteSenzaAnnoCorso_AnnoCorsoDefaultaA1() {
        when(passwordEncoder.encode("Pass1!")).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Mario").cognome("Rossi").email("m@test.it")
                .ruolo(Ruolo.STUDENTE).cf("RSSMRA80A01H501R")
                .dataNascita(LocalDate.of(1990, 1, 1))
                .build(); // annoCorso null implica default 1

        Utente utente = utenteGenerator.costruisci(req, "mario.rossi", "Pass1!");

        assertInstanceOf(Studente.class, utente);
        assertEquals(1, ((Studente) utente).getAnnoCorso(), "annoCorso deve defaultare a 1");
        assertEquals("Mario", utente.getNome());
        assertEquals("mario.rossi", utente.getUsername());
        assertTrue(utente.isPasswordDaModificare());
        assertTrue(utente.isAttivo());
    }

    @Test
    @DisplayName("costruisci | STUDENTE con annoCorso esplicito | annoCorso impostato correttamente")
    void testCostruisci_StudenteConAnnoCorsoEsplicito_AnnoCorsoImpostatoCorrettamente() {
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Anna").cognome("Verdi").email("a@test.it")
                .ruolo(Ruolo.STUDENTE).annoCorso(2).build();

        Utente utente = utenteGenerator.costruisci(req, "anna.verdi", "Pass!");

        assertEquals(2, ((Studente) utente).getAnnoCorso());
    }

    @Test
    @DisplayName("costruisci | ruolo DOCENTE | istanza Docente con specializzazione")
    void testCostruisci_RuoloDocente_IstanzaDocenteConSpecializzazione() {
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Luca").cognome("Bianchi").email("l@test.it")
                .ruolo(Ruolo.DOCENTE).specializzazione("Java").build();

        Utente utente = utenteGenerator.costruisci(req, "luca.bianchi", "Pass!");

        assertInstanceOf(Docente.class, utente);
        assertEquals("Java", ((Docente) utente).getSpecializzazione());
        assertTrue(utente.isPasswordDaModificare());
    }

    @Test
    @DisplayName("costruisci | ruolo TUTOR | istanza Tutor con campi di base")
    void testCostruisci_RuoloTutor_IstanzaTutorConCampiDiBase() {
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Sara").cognome("Neri").email("s@test.it")
                .ruolo(Ruolo.TUTOR).telefono("333111222").build();

        Utente utente = utenteGenerator.costruisci(req, "sara.neri", "Pass!");

        assertInstanceOf(Tutor.class, utente);
        assertEquals("333111222", utente.getTelefono());
    }

    @Test
    @DisplayName("costruisci | TUTOR_AZ senza aziendaId | TutorAziendale creato senza FK azienda")
    void testCostruisci_TutorAzSenzaAziendaId_TutorAziendaleCreatoCenzaFkAzienda() {
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Giorgio").cognome("Ferrari").email("g@test.it")
                .ruolo(Ruolo.TUTOR_AZ).build();

        Utente utente = utenteGenerator.costruisci(req, "giorgio.ferrari", "Pass!");

        assertInstanceOf(TutorAziendale.class, utente);
        assertNull(((TutorAziendale) utente).getAzienda(), "senza aziendaId l'azienda rimane null");
        verifyNoInteractions(aziendaRepository);
    }

    @Test
    @DisplayName("costruisci | TUTOR_AZ con aziendaId valido | azienda caricata dal repository")
    void testCostruisci_TutorAzConAziendaIdValido_AziendaCaricataDalRepository() {
        Azienda azienda = Azienda.builder().id(10L).ragioneSociale("TechSrl").build();
        when(aziendaRepository.findById(10L)).thenReturn(Optional.of(azienda));
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Fabio").cognome("Conti").email("f@test.it")
                .ruolo(Ruolo.TUTOR_AZ).aziendaId(10L).build();

        Utente utente = utenteGenerator.costruisci(req, "fabio.conti", "Pass!");

        assertInstanceOf(TutorAziendale.class, utente);
        assertEquals(azienda, ((TutorAziendale) utente).getAzienda());
        verify(aziendaRepository).findById(10L);
    }

    @Test
    @DisplayName("costruisci | TUTOR_AZ con aziendaId non trovato | lancia ResourceNotFoundException")
    void testCostruisci_TutorAzConAziendaIdNonTrovato_LanciaResourceNotFoundException() {
        when(aziendaRepository.findById(99L)).thenReturn(Optional.empty());
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Test").cognome("Test").email("t@test.it")
                .ruolo(Ruolo.TUTOR_AZ).aziendaId(99L).build();

        assertThrows(ResourceNotFoundException.class,
                () -> utenteGenerator.costruisci(req, "test.test", "Pass!"));
    }

    @Test
    @DisplayName("costruisci | ruolo ADMIN | istanza Utente base con cf, dataNascita e telefono")
    void testCostruisci_RuoloAdmin_IstanzaUtenteBaseConCfDataNascitaETelefono() {
        when(passwordEncoder.encode(anyString())).thenReturn("$hash");
        UtenteRequest req = UtenteRequest.builder()
                .nome("Admin").cognome("Sys").email("admin@test.it")
                .ruolo(Ruolo.ADMIN)
                .cf("SYSADM80A01H501Z")
                .dataNascita(LocalDate.of(1985, 6, 15))
                .telefono("06111222").build();

        Utente utente = utenteGenerator.costruisci(req, "admin.sys", "Pass!");

        // ADMIN corrisponde alla classe base Utente (non a una sottoclasse)
        assertEquals(Utente.class, utente.getClass(), "ADMIN deve essere classe base Utente");
        assertEquals("SYSADM80A01H501Z", utente.getCf());
        assertEquals(LocalDate.of(1985, 6, 15), utente.getDataNascita());
        assertEquals("06111222", utente.getTelefono());
        assertTrue(utente.isPasswordDaModificare());
    }

    // ===== ExcelUtils =====

    @Test
    @DisplayName("ExcelUtils.leggiCella | cella stringa con spazi | restituisce valore trimmed")
    void testExcelUtils_CellaStringaConSpazi_RestitoisceValoreTrimmed() throws Exception {
        ExcelUtils excelUtils = new ExcelUtils();
        try (Workbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet();
            Row row = sheet.createRow(0);
            row.createCell(0).setCellValue("  Valore Test  ");

            String result = excelUtils.leggiCella(row, 0);

            assertEquals("Valore Test", result, "trim() deve rimuovere spazi");
        }
    }

    @Test
    @DisplayName("ExcelUtils.leggiCella | cella numerica | restituisce valore come stringa intera")
    void testExcelUtils_CellaNumerica_RestitoisceValoreComeStringaIntera() throws Exception {
        ExcelUtils excelUtils = new ExcelUtils();
        try (Workbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet();
            Row row = sheet.createRow(0);
            row.createCell(0).setCellValue(42.0);

            String result = excelUtils.leggiCella(row, 0);

            assertEquals("42", result, "numero deve essere convertito a intero (senza decimali)");
        }
    }

    @Test
    @DisplayName("ExcelUtils.leggiCella | cella nulla | restituisce null")
    void testExcelUtils_CellaNulla_RestitoisceNull() throws Exception {
        ExcelUtils excelUtils = new ExcelUtils();
        try (Workbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet();
            Row row = sheet.createRow(0); // cella 0 non creata

            String result = excelUtils.leggiCella(row, 0);

            assertNull(result);
        }
    }
}
