package it.its_register.backend.export;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.model.Studente;
import it.its_register.backend.pattern.strategy.PresenzeCorsoData;
import it.its_register.backend.pattern.strategy.PresenzeMensiliXlsxStrategy;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test del formato XLSX multi-foglio per le presenze del corso.
 * Verifica struttura e contenuto del file prodotto dalla Strategy.
 */
class PresenzeMensiliXlsxStrategyTest {

    private final PresenzeMensiliXlsxStrategy strategy = new PresenzeMensiliXlsxStrategy();

    private static final ExportConfig CONFIG = new ExportConfig(
            "ITS Test", 1L, "Corso 2024", 3, 2024, Locale.ITALIAN, "", "", "");

    @Test
    @DisplayName("serialize | produce workbook multi-foglio con RIEPILOGO")
    void testSerialize_MultiFoglio_ProdottoWorkbookConRiepilogo() throws Exception {
        // Setup — 2 studenti, 2 mesi
        Studente s1 = new Studente();
        s1.setId(1L); s1.setNome("Mario"); s1.setCognome("Rossi");

        Studente s2 = new Studente();
        s2.setId(2L); s2.setNome("Luigi"); s2.setCognome("Bianchi");

        LocalDate g1 = LocalDate.of(2025, 3, 4);
        LocalDate g2 = LocalDate.of(2025, 4, 7);

        Map<Long, Map<LocalDate, Double>> presenzeMar = new HashMap<>();
        presenzeMar.put(1L, Map.of(g1, 2.0));
        presenzeMar.put(2L, Map.of(g1, 2.0));
        Map<LocalDate, Double> oreTotMar = Map.of(g1, 2.0);

        Map<Long, Map<LocalDate, Double>> presenzeApr = new HashMap<>();
        presenzeApr.put(1L, Map.of(g2, 0.0));
        presenzeApr.put(2L, Map.of(g2, 2.0));
        Map<LocalDate, Double> oreTotApr = Map.of(g2, 2.0);

        PresenzeCorsoData.MeseData mesoMar = new PresenzeCorsoData.MeseData(
                YearMonth.of(2025, 3), List.of(g1), presenzeMar, oreTotMar);
        PresenzeCorsoData.MeseData meseApr = new PresenzeCorsoData.MeseData(
                YearMonth.of(2025, 4), List.of(g2), presenzeApr, oreTotApr);

        PresenzeCorsoData data = new PresenzeCorsoData(List.of(s1, s2),
                List.of(mesoMar, meseApr), "Tutor Test");

        // call
        byte[] bytes = strategy.serialize(data, CONFIG);

        assertNotNull(bytes);
        assertTrue(bytes.length > 0);

        try (Workbook wb = new XSSFWorkbook(new ByteArrayInputStream(bytes))) {
            // Foglio 0: 03-2025, Foglio 1: 04-2025, Foglio 2: RIEPILOGO
            assertEquals(3, wb.getNumberOfSheets());
            assertEquals("03-2025", wb.getSheetName(0));
            assertEquals("04-2025", wb.getSheetName(1));
            assertEquals("RIEPILOGO", wb.getSheetName(2));

            // Verifica struttura foglio mensile
            Sheet sheetMar = wb.getSheetAt(0);
            assertEquals("Studente", sheetMar.getRow(0).getCell(0).getStringCellValue());
            // Riga TUTOR finale
            int ultimaRiga = sheetMar.getLastRowNum();
            assertTrue(sheetMar.getRow(ultimaRiga).getCell(0).getStringCellValue().startsWith("TUTOR"));

            // Verifica RIEPILOGO — header presente (2 mesi + Totale Ore + % Presenze = col 0..4)
            Sheet riepilogo = wb.getSheetAt(2);
            assertEquals("Studente", riepilogo.getRow(0).getCell(0).getStringCellValue());
            assertEquals("Totale Ore", riepilogo.getRow(0).getCell(3).getStringCellValue());
            assertEquals("% Presenze", riepilogo.getRow(0).getCell(4).getStringCellValue());
        }
    }

    @Test
    @DisplayName("serialize | lista mesi vuota produce solo foglio RIEPILOGO con header")
    void testSerialize_MesiVuoti_ProdottoSoloFoglioRiepilogo() throws Exception {
        PresenzeCorsoData data = new PresenzeCorsoData(List.of(), List.of(), "Tutor");

        byte[] bytes = strategy.serialize(data, CONFIG);

        assertNotNull(bytes);
        assertTrue(bytes.length > 0);

        try (Workbook wb = new XSSFWorkbook(new ByteArrayInputStream(bytes))) {
            assertEquals(1, wb.getNumberOfSheets());
            assertEquals("RIEPILOGO", wb.getSheetName(0));
            // Header row presente
            assertNotNull(wb.getSheetAt(0).getRow(0));
            assertEquals("Studente", wb.getSheetAt(0).getRow(0).getCell(0).getStringCellValue());
            // Nessuna riga dati
            assertNull(wb.getSheetAt(0).getRow(1));
        }
    }
}
