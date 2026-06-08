package it.its_register.backend.service;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.ImportResultResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.IscrizioneEdizioneMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.*;
import it.its_register.backend.service.impl.ImportazioneServiceImpl;
import it.its_register.backend.util.ExcelUtils;
import it.its_register.backend.util.UtenteGenerator;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.LocalDate;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

/**
 * Test unitari per ImportazioneServiceImpl: importa() con template Personale
 * e Partecipanti, gestione errori di riga, formato file non riconosciuto.
 */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class ImportazioneServiceImplTest {

    @Mock private UtenteRepository             utenteRepository;
    @Mock private EdizioneRepository           edizioneRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock private AziendaRepository            aziendaRepository;
    @Mock private UsernameGeneratorService     usernameGeneratorService;
    @Mock private PasswordGeneratorService     passwordGeneratorService;
    @Mock private CredenzialiService           credenzialiService;
    @Mock private UtenteGenerator utenteGenerator;
    @Mock private ExcelUtils                   excelUtils;
    @Mock private IscrizioneEdizioneMapper     iscrizioneMapper;

    @InjectMocks
    private ImportazioneServiceImpl importazioneService;

    // ===== Helper per creare XLSX in memoria =====

    /** Crea un MultipartFile XLSX con il foglio specificato e righe di dati. */
    private MultipartFile creaExcelPersonale(String[][] righe) throws IOException {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            var sheet = wb.createSheet("Elenco Personale");
            // Riga 0 = intestazione
            sheet.createRow(0);
            for (int i = 0; i < righe.length; i++) {
                var row = sheet.createRow(i + 1);
                for (int j = 0; j < righe[i].length; j++) {
                    row.createCell(j).setCellValue(righe[i][j]);
                }
            }
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            wb.write(baos);
            return new MockMultipartFile("file", "personale.xlsx",
                    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                    baos.toByteArray());
        }
    }

    private MultipartFile creaExcelPartecipanti(String[][] righe) throws IOException {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            var sheet = wb.createSheet("Elenco Partecipanti");
            sheet.createRow(0);
            for (int i = 0; i < righe.length; i++) {
                var row = sheet.createRow(i + 1);
                for (int j = 0; j < righe[i].length; j++) {
                    row.createCell(j).setCellValue(righe[i][j]);
                }
            }
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            wb.write(baos);
            return new MockMultipartFile("file", "partecipanti.xlsx",
                    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                    baos.toByteArray());
        }
    }

    private MultipartFile creaExcelFoglioSconosciuto() throws IOException {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            wb.createSheet("Foglio Sconosciuto");
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            wb.write(baos);
            return new MockMultipartFile("file", "sconosciuto.xlsx",
                    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                    baos.toByteArray());
        }
    }

    // ===== Personale =====

    @Test
    @DisplayName("importa - Personale con riga TUTOR valida | 1 importato, 0 errori")
    void testImporta_Personale_TutorValido() throws Exception {
        // setup — Excel con 1 riga: cf, cognome, nome, + col7='' col8='SI' (TUTOR)
        // [cf, cognome, nome, '', '', '', '', '', 'SI', '', ...] = TUTOR (col 8)
        MultipartFile file = creaExcelPersonale(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario", "", "", "", "", "", "SI", ""}
        });

        Tutor tutor = new Tutor();
        tutor.setId(1L);
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("RSSMRA80A01H501R");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");
        when(excelUtils.leggiCella(any(), eq(7))).thenReturn(null);   // non ADMIN
        when(excelUtils.leggiCella(any(), eq(8))).thenReturn("SI");   // TUTOR
        when(excelUtils.leggiCella(any(), eq(9))).thenReturn(null);

        when(usernameGeneratorService.genera("Mario", "Rossi")).thenReturn("mario.rossi");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), eq("mario.rossi"), eq("Pass1!"))).thenReturn(tutor);
        when(utenteRepository.save(tutor)).thenReturn(tutor);
        when(credenzialiService.generaZipMassivo(any(), anyString())).thenReturn("/path/zip");

        // call
        ImportResultResponse result = importazioneService.importa(file, null);

        // assert
        assertEquals(1, result.getImportati());
        assertTrue(result.getErrori().isEmpty());
        verify(utenteRepository).save(tutor);
    }

    @Test
    @DisplayName("importa - Personale con CF mancante | 0 importati, 1 errore")
    void testImporta_Personale_CfMancante() throws Exception {
        // setup — riga senza CF
        MultipartFile file = creaExcelPersonale(new String[][]{
                {"", "Rossi", "Mario", "", "", "", "", "", "SI", ""}
        });
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn(""); // CF vuoto
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");

        // call
        ImportResultResponse result = importazioneService.importa(file, null);

        // assert
        assertEquals(0, result.getImportati());
        assertEquals(1, result.getErrori().size());
        assertEquals("cf", result.getErrori().get(0).campo());
    }

    @Test
    @DisplayName("importa - Personale con ruolo non mappato | avvertimento aggiunto")
    void testImporta_Personale_RuoloNonMappato() throws Exception {
        // setup — tutte le colonne ruolo sono null
        MultipartFile file = creaExcelPersonale(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario", "", "", "", "", "", "", ""}
        });
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("RSSMRA80A01H501R");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");
        when(excelUtils.leggiCella(any(), eq(7))).thenReturn(null);
        when(excelUtils.leggiCella(any(), eq(8))).thenReturn(null);
        when(excelUtils.leggiCella(any(), eq(9))).thenReturn(null);

        // call
        ImportResultResponse result = importazioneService.importa(file, null);

        // assert
        assertEquals(0, result.getImportati());
        assertFalse(result.getAvvertimenti().isEmpty(), "deve esserci almeno 1 avvertimento");
    }

    @Test
    @DisplayName("importa | Personale con ruolo ADMIN valido")
    void testImporta_Personale_AdminValido() throws Exception {
        MultipartFile file = creaExcelPersonale(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario", "", "", "", "", "SI", "", ""}
        });

        Utente admin = new Utente();
        admin.setId(10L);
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("RSSMRA80A01H501R");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");
        when(excelUtils.leggiCella(any(), eq(7))).thenReturn("SI");
        when(usernameGeneratorService.genera("Mario", "Rossi")).thenReturn("mario.rossi");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), eq("mario.rossi"), eq("Pass1!"))).thenReturn(admin);
        when(utenteRepository.save(admin)).thenReturn(admin);
        when(credenzialiService.generaZipMassivo(any(), anyString())).thenReturn("/path/zip");

        ImportResultResponse result = importazioneService.importa(file, null);

        assertEquals(1, result.getImportati());
        assertNotNull(result.getZipUrlPersonale());
    }

    @Test
    @DisplayName("importa | Personale con ruolo DOCENTE valido")
    void testImporta_Personale_DocenteValido() throws Exception {
        MultipartFile file = creaExcelPersonale(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario", "", "", "", "", "", "", "SI"}
        });

        Docente docente = new Docente();
        docente.setId(11L);
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("RSSMRA80A01H501R");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");
        when(excelUtils.leggiCella(any(), eq(7))).thenReturn(null);
        when(excelUtils.leggiCella(any(), eq(8))).thenReturn(null);
        when(excelUtils.leggiCella(any(), eq(9))).thenReturn("SI");
        when(usernameGeneratorService.genera("Mario", "Rossi")).thenReturn("mario.rossi");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), eq("mario.rossi"), eq("Pass1!"))).thenReturn(docente);
        when(utenteRepository.save(docente)).thenReturn(docente);
        when(credenzialiService.generaZipMassivo(any(), anyString())).thenReturn("/path/zip");

        ImportResultResponse result = importazioneService.importa(file, null);

        assertEquals(1, result.getImportati());
        assertNotNull(result.getZipUrlPersonale());
    }

    // ===== Partecipanti =====

    @Test
    @DisplayName("importa - Partecipanti senza edizioneId | ValidationException")
    void testImporta_Partecipanti_SenzaEdizioneId() throws Exception {
        // setup
        MultipartFile file = creaExcelPartecipanti(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario"}
        });

        // call + assert — edizioneId null deve essere rifiutato
        assertThrows(ValidationException.class,
                () -> importazioneService.importa(file, null));
    }

    @Test
    @DisplayName("importa - Partecipanti validi | 1 studente importato e iscritto")
    void testImporta_Partecipanti_Validi() throws Exception {
        // setup
        MultipartFile file = creaExcelPartecipanti(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario", "01/01/1990", "", "", "", "", "", "", "", "1"}
        });
        Edizione edizione = Edizione.builder().id(1L).nome("ITS 2024").build();
        Studente studente = new Studente(); studente.setId(1L);

        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("RSSMRA80A01H501R");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");
        // col 3 = data, col 11 = annoCorso: esclusi dalla leggiCella per il parsing date
        when(excelUtils.leggiCella(any(), eq(11))).thenReturn("1");

        when(usernameGeneratorService.genera("Mario", "Rossi")).thenReturn("mario.rossi");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), anyString(), anyString())).thenReturn(studente);
        when(utenteRepository.save(studente)).thenReturn(studente);
        when(iscrizioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(credenzialiService.generaZipMassivo(any(), anyString())).thenReturn("/path/zip");

        // call
        ImportResultResponse result = importazioneService.importa(file, 1L);

        // assert
        assertEquals(1, result.getImportati());
        verify(iscrizioneRepository).save(any());
    }

    @Test
    @DisplayName("importa | Partecipanti con edizione inesistente")
    void testImporta_Partecipanti_EdizioneInesistente() throws Exception {
        MultipartFile file = creaExcelPartecipanti(new String[][]{
                {"RSSMRA80A01H501R", "Rossi", "Mario"}
        });
        when(edizioneRepository.findById(99L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> importazioneService.importa(file, 99L));
    }

    @Test
    @DisplayName("importa | Partecipanti con CF mancante produce errore")
    void testImporta_Partecipanti_CfMancante() throws Exception {
        MultipartFile file = creaExcelPartecipanti(new String[][]{
                {"", "Rossi", "Mario"}
        });
        Edizione edizione = Edizione.builder().id(1L).nome("ITS 2024").build();
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");

        ImportResultResponse result = importazioneService.importa(file, 1L);

        assertEquals(0, result.getImportati());
        assertEquals(1, result.getErrori().size());
        assertNull(result.getZipUrlStudenti());
    }

    @Test
    @DisplayName("importa | Partecipanti con data numerica e anno non valido usa default")
    void testImporta_Partecipanti_DataNumericaEAnnoDefault() throws Exception {
        MultipartFile file;
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            var sheet = wb.createSheet("Elenco Partecipanti");
            sheet.createRow(0);
            var row = sheet.createRow(1);
            row.createCell(0).setCellValue("RSSMRA80A01H501R");
            row.createCell(1).setCellValue("Rossi");
            row.createCell(2).setCellValue("Mario");
            Cell dateCell = row.createCell(3);
            dateCell.setCellValue(java.sql.Date.valueOf(LocalDate.of(1990, 1, 1)));
            CellStyle dateStyle = wb.createCellStyle();
            short dataFormat = wb.getCreationHelper().createDataFormat().getFormat("dd/MM/yyyy");
            dateStyle.setDataFormat(dataFormat);
            dateCell.setCellStyle(dateStyle);
            row.createCell(11).setCellValue("abc");

            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            wb.write(baos);
            file = new MockMultipartFile("file", "partecipanti.xlsx",
                    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                    baos.toByteArray());
        }

        Edizione edizione = Edizione.builder().id(1L).nome("ITS 2024").build();
        Studente studente = new Studente();
        studente.setId(12L);
        when(edizioneRepository.findById(1L)).thenReturn(Optional.of(edizione));
        when(excelUtils.leggiCella(any(), eq(0))).thenReturn("RSSMRA80A01H501R");
        when(excelUtils.leggiCella(any(), eq(1))).thenReturn("Rossi");
        when(excelUtils.leggiCella(any(), eq(2))).thenReturn("Mario");
        when(excelUtils.leggiCella(any(), eq(11))).thenReturn("abc");
        when(usernameGeneratorService.genera("Mario", "Rossi")).thenReturn("mario.rossi");
        when(passwordGeneratorService.genera()).thenReturn("Pass1!");
        when(utenteGenerator.costruisci(any(), anyString(), anyString())).thenAnswer(inv -> {
            UtenteRequest request = inv.getArgument(0);
            studente.setDataNascita(request.getDataNascita());
            studente.setAnnoCorso(request.getAnnoCorso());
            return studente;
        });
        when(utenteRepository.save(studente)).thenReturn(studente);
        when(iscrizioneRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(credenzialiService.generaZipMassivo(any(), anyString())).thenReturn("/path/zip");

        ImportResultResponse result = importazioneService.importa(file, 1L);

        assertEquals(1, result.getImportati());
        assertEquals(LocalDate.of(1990, 1, 1), studente.getDataNascita());
        assertEquals(1, studente.getAnnoCorso());
    }

    // ===== Formato file sconosciuto =====

    @Test
    @DisplayName("importa - foglio Excel sconosciuto | ValidationException")
    void testImporta_FoglioSconosciuto_ComportamentoAtteso() throws Exception {
        // setup
        MultipartFile file = creaExcelFoglioSconosciuto();

        // call + assert
        assertThrows(ValidationException.class,
                () -> importazioneService.importa(file, null));
    }
}
