package it.its_register.backend.pattern.strategy;

import it.its_register.backend.dto.ExportConfig;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Component;

import java.io.ByteArrayOutputStream;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Strategy che produce il file XLSX nel formato RIEPILOGO_Ore_Svolte_Docenti siciliafse1420.
 * <p>
 * Struttura del foglio "ED CORSO":
 * <ul>
 *   <li>Righe 0-1: metadati (Qualifica/Sede, Edizione/Anno)</li>
 *   <li>Riga 2: spacer</li>
 *   <li>Riga 3: intestazione colonne — Docente | Modulo | Ore Prev. | date per mese + TOT | Ore SVOLTE | Ore da programmare</li>
 *   <li>Righe 4+: una riga per coppia Docente-Modulo</li>
 * </ul>
 * </p>
 */
@Component
public class RiepilogoDocentiXlsxStrategy implements ExportStrategy<RiepilogoDocentiData> {

    private static final DateTimeFormatter FMT_DATA = DateTimeFormatter.ofPattern("dd/MM/yy");
    private static final DateTimeFormatter FMT_MESE_ANNO = DateTimeFormatter.ofPattern("MM/yyyy");

    @Override
    public byte[] serialize(RiepilogoDocentiData data, ExportConfig config) {
        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("ED CORSO");

            CellStyle headerStyle  = creaStileHeader(workbook);
            CellStyle totMeseStyle = creaStileTotMese(workbook);
            CellStyle boldStyle    = creaStileBold(workbook);

            // ── Righe metadati 0-2 ───────────────────────────────────────────
            Row row0 = sheet.createRow(0);
            row0.createCell(0).setCellValue("Annualità finanziata a.s.f.");
            row0.createCell(1).setCellValue(config.nomeFinanziamento());

            Row row1 = sheet.createRow(1);
            row1.createCell(0).setCellValue("Qualifica Professionale");
            row1.createCell(1).setCellValue(config.nomeEdizione());
            row1.createCell(2).setCellValue("Anno: " + config.anno());

            sheet.createRow(2); // spacer

            // ── Raggruppa date per mese (TreeMap --> ordine crescente) ─────────
            Set<LocalDate> dateSet = new TreeSet<>();
            data.oreSvoltePerData().values().forEach(m -> dateSet.addAll(m.keySet()));

            Map<YearMonth, List<LocalDate>> datePerMese = dateSet.stream()
                    .collect(Collectors.groupingBy(
                            YearMonth::from,
                            TreeMap::new,
                            Collectors.collectingAndThen(
                                    Collectors.toList(),
                                    l -> { Collections.sort(l); return l; })));

            // ── Riga 3: intestazione colonne ─────────────────────────────────
            Row header = sheet.createRow(3);
            int col = 0;

            Cell cDocente = header.createCell(col++);
            cDocente.setCellValue("Docente");
            cDocente.setCellStyle(headerStyle);

            Cell cModulo = header.createCell(col++);
            cModulo.setCellValue("Modulo");
            cModulo.setCellStyle(headerStyle);

            Cell cOrePrev = header.createCell(col++);
            cOrePrev.setCellValue("Ore Prev.");
            cOrePrev.setCellStyle(headerStyle);

            // Indici colonne per ogni data e per i TOT mensili
            Map<LocalDate, Integer> colPerData = new LinkedHashMap<>();
            Map<YearMonth, Integer> colTotMese = new LinkedHashMap<>();

            for (Map.Entry<YearMonth, List<LocalDate>> entry : datePerMese.entrySet()) {
                YearMonth ym = entry.getKey();
                for (LocalDate d : entry.getValue()) {
                    Cell c = header.createCell(col);
                    c.setCellValue(d.format(FMT_DATA));
                    c.setCellStyle(headerStyle);
                    colPerData.put(d, col);
                    col++;
                }
                Cell totCell = header.createCell(col);
                totCell.setCellValue("TOT " + ym.format(FMT_MESE_ANNO));
                totCell.setCellStyle(totMeseStyle);
                colTotMese.put(ym, col);
                col++;
            }

            Cell cOreSvolte = header.createCell(col++);
            cOreSvolte.setCellValue("Ore SVOLTE");
            cOreSvolte.setCellStyle(boldStyle);

            Cell cOreProg = header.createCell(col++);
            cOreProg.setCellValue("Ore da programmare");
            cOreProg.setCellStyle(boldStyle);

            int totalCols = col;

            // ── Righe dati (riga 4+) ─────────────────────────────────────────
            int rigaIdx = 4;
            for (RiepilogoDocentiData.Riga entry : data.docentiModuli()) {
                String chiave = entry.chiave();

                Map<LocalDate, Double> orePerData = data.oreSvoltePerData()
                        .getOrDefault(chiave, Collections.emptyMap());
                int orePreviste = data.orePreviste().getOrDefault(chiave, 0);

                Row riga = sheet.createRow(rigaIdx++);
                riga.createCell(0).setCellValue(entry.nomeCompleto());
                riga.createCell(1).setCellValue(entry.moduloNome());
                riga.createCell(2).setCellValue(orePreviste);

                double oreSvolte = 0.0;

                for (Map.Entry<YearMonth, List<LocalDate>> meseEntry : datePerMese.entrySet()) {
                    YearMonth ym = meseEntry.getKey();
                    double totMese = 0.0;
                    for (LocalDate d : meseEntry.getValue()) {
                        double ore = orePerData.getOrDefault(d, 0.0);
                        riga.createCell(colPerData.get(d)).setCellValue(ore);
                        totMese += ore;
                        oreSvolte += ore;
                    }
                    riga.createCell(colTotMese.get(ym)).setCellValue(totMese);
                }

                int colOreSvolte = totalCols - 2;
                int colOreProg   = totalCols - 1;
                riga.createCell(colOreSvolte).setCellValue(oreSvolte);
                riga.createCell(colOreProg).setCellValue(Math.max(0, orePreviste - oreSvolte));
            }

            // ── AutoSize ─────────────────────────────────────────────────────
            for (int i = 0; i < totalCols; i++) {
                sheet.autoSizeColumn(i);
            }

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            workbook.write(out);
            return out.toByteArray();
        } catch (java.io.IOException e) {
            throw new RuntimeException("Errore serializzazione XLSX riepilogo docenti", e);
        }
    }

    // ── Stili ────────────────────────────────────────────────────────────────

    private CellStyle creaStileHeader(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        Font font = workbook.createFont();
        font.setBold(true);
        style.setFont(font);
        style.setFillForegroundColor(IndexedColors.LIGHT_BLUE.getIndex());
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        return style;
    }

    private CellStyle creaStileTotMese(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        Font font = workbook.createFont();
        font.setBold(true);
        style.setFont(font);
        style.setFillForegroundColor(IndexedColors.LIGHT_YELLOW.getIndex());
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        return style;
    }

    private CellStyle creaStileBold(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        Font font = workbook.createFont();
        font.setBold(true);
        style.setFont(font);
        return style;
    }
}
