package it.its_register.backend.pattern;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.model.*;
import it.its_register.backend.pattern.strategy.*;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.*;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test per le strategie di serializzazione XLSX: RiepilogoDocenti e Calendario.
 * Verifica la struttura del file prodotto e la gestione di input vuoti.
 */
class StrategyXlsxTest {

    private final RiepilogoDocentiXlsxStrategy riepilogoStrategy = new RiepilogoDocentiXlsxStrategy();
    private final CalendarioXlsxStrategy       calendarioStrategy = new CalendarioXlsxStrategy();

    private static final ExportConfig CONFIG = new ExportConfig(
            "ITS Test", 1L, "Corso 2024", 3, 2024,
            Locale.ITALIAN, "", "", "");

    @Test
    @DisplayName("RiepilogoDocentiXlsxStrategy.serialize | dati docenti presenti | struttura XLSX valida")
    void testRiepilogoDocentiSerialize_DatiDocentiPresenti_StrutturaXlsxValida() throws Exception {
        RiepilogoDocentiData data = new RiepilogoDocentiData(
                List.of(new RiepilogoDocentiData.Riga(1L, "T D", 1L, "Java 21")),
                Map.of("1_1", 40),
                Map.of("1_1", Map.of(LocalDate.of(2024, 3, 5), 4.0))
        );

        byte[] bytes = riepilogoStrategy.serialize(data, CONFIG);

        assertNotNull(bytes);
        assertTrue(bytes.length > 0);

        try (Workbook wb = new XSSFWorkbook(new ByteArrayInputStream(bytes))) {
            Sheet sheet = wb.getSheetAt(0);
            assertNotNull(sheet);
            assertEquals("ED CORSO", sheet.getSheetName());
            // riga 0: metadato Annualità
            assertNotNull(sheet.getRow(0));
            assertEquals("Annualità finanziata a.s.f.", sheet.getRow(0).getCell(0).getStringCellValue());
            // riga 3: intestazione colonne
            assertNotNull(sheet.getRow(3));
            assertEquals("Docente", sheet.getRow(3).getCell(0).getStringCellValue());
            // riga 4: prima riga dati
            assertNotNull(sheet.getRow(4));
        }
    }

    @Test
    @DisplayName("RiepilogoDocentiXlsxStrategy.serialize | lista docenti vuota | file XLSX valido prodotto")
    void testRiepilogoDocentiSerialize_ListaDocentiVuota_FileXlsxValidoProdotto() throws Exception {
        RiepilogoDocentiData data = new RiepilogoDocentiData(
                List.of(), Map.of(), Map.of());

        byte[] bytes = riepilogoStrategy.serialize(data, CONFIG);

        assertNotNull(bytes);
        assertTrue(bytes.length > 0);
    }

    @Test
    @DisplayName("CalendarioXlsxStrategy.serialize | lezioni presenti | struttura XLSX valida")
    void testCalendarioSerialize_LezioniPresenti_StrutturaXlsxValida() throws Exception {
        Modulo modulo = Modulo.builder().id(1L).nome("Java 21").build();
        Lezione lezione = Lezione.builder()
                .id(1L)
                .data(LocalDate.of(2024, 3, 10))
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Introduzione")
                .modulo(modulo)
                .build();
        lezione.inizializzaStatoPianificata();

        CalendarioData data = new CalendarioData(List.of(lezione), List.of(modulo), Map.of(), "");

        byte[] bytes = calendarioStrategy.serialize(data, CONFIG);

        assertNotNull(bytes);
        assertTrue(bytes.length > 0);

        try (Workbook wb = new XSSFWorkbook(new ByteArrayInputStream(bytes))) {
            Sheet sheet = wb.getSheetAt(0);
            assertNotNull(sheet);
            // riga 0: header con "GIORNO"
            assertNotNull(sheet.getRow(0));
            assertEquals("GIORNO", sheet.getRow(0).getCell(0).getStringCellValue());
            // riga 1: prima riga dati
            assertNotNull(sheet.getRow(1));
        }
    }

    @Test
    @DisplayName("CalendarioXlsxStrategy.serialize | lista lezioni vuota | file XLSX valido prodotto")
    void testCalendarioSerialize_ListaLezioniVuota_FileXlsxValidoProdotto() throws Exception {
        CalendarioData data = new CalendarioData(List.of(), List.of(), Map.of(), "");

        byte[] bytes = calendarioStrategy.serialize(data, CONFIG);

        assertNotNull(bytes);
    }
}
