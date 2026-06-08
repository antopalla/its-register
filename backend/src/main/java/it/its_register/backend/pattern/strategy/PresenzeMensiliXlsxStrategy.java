package it.its_register.backend.pattern.strategy;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.model.Studente;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Component;

import java.io.ByteArrayOutputStream;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Collections;
import java.util.List;

/**
 * Strategy che produce il file XLSX nel formato CONTROLLO_PRESENZE siciliafse1420.
 * <p>
 * Struttura del workbook:
 * <ul>
 *   <li>Un foglio per ogni mese con lezioni completate, nominato {@code MM-YYYY}</li>
 *   <li>Ogni foglio mensile: header bold (Studente + dd/MM per ogni giorno lezione),
 *       righe studenti (cognome nome + ore presenziate), riga TUTOR finale</li>
 *   <li>Foglio {@code RIEPILOGO}: totale ore per mese per studente + percentuale presenze</li>
 * </ul>
 * Se non esistono lezioni completate, il workbook contiene solo il foglio RIEPILOGO
 * con la riga di intestazione e nessuna riga dati.
 * </p>
 */
@Component
public class PresenzeMensiliXlsxStrategy implements ExportStrategy<PresenzeCorsoData> {

    private static final DateTimeFormatter FMT_GIORNO = DateTimeFormatter.ofPattern("dd/MM");

    @Override
    public byte[] serialize(PresenzeCorsoData data, ExportConfig config) {
        try (Workbook workbook = new XSSFWorkbook()) {
            CellStyle headerStyle = creaStileHeader(workbook);

            // --- Foglio per ogni mese ---
            for (PresenzeCorsoData.MeseData meseData : data.mesi()) {
                String nomeFoglio = String.format("%02d-%d",
                        meseData.periodo().getMonthValue(),
                        meseData.periodo().getYear());
                Sheet sheet = workbook.createSheet(nomeFoglio);

                List<LocalDate> giorni = meseData.giorniConLezione();

                // Riga 0: header bold — "Studente" + un giorno per colonna (dd/MM)
                Row rigaHeader = sheet.createRow(0);
                Cell cellStudente = rigaHeader.createCell(0);
                cellStudente.setCellValue("Studente");
                cellStudente.setCellStyle(headerStyle);

                for (int i = 0; i < giorni.size(); i++) {
                    Cell cell = rigaHeader.createCell(i + 1);
                    cell.setCellValue(giorni.get(i).format(FMT_GIORNO));
                    cell.setCellStyle(headerStyle);
                }

                // Righe studenti
                int rigaIdx = 1;
                for (Studente studente : data.studenti()) {
                    Row riga = sheet.createRow(rigaIdx++);
                    riga.createCell(0).setCellValue(studente.getCognome() + " " + studente.getNome());

                    for (int i = 0; i < giorni.size(); i++) {
                        double orePresenziate = meseData.presenze()
                                .getOrDefault(studente.getId(), Collections.emptyMap())
                                .getOrDefault(giorni.get(i), 0.0);
                        riga.createCell(i + 1).setCellValue(orePresenziate);
                    }
                }

                // Riga TUTOR finale — nome in col 0, colonne giorno vuote
                Row rigaTutor = sheet.createRow(rigaIdx);
                rigaTutor.createCell(0).setCellValue("TUTOR: " + data.nomeTutor());

                // Adatta larghezza colonne
                for (int i = 0; i <= giorni.size(); i++) {
                    sheet.autoSizeColumn(i);
                }
            }

            // --- Foglio RIEPILOGO ---
            Sheet riepilogo = workbook.createSheet("RIEPILOGO");
            List<PresenzeCorsoData.MeseData> mesi = data.mesi();

            // Riga 0: header — "Studente" + MM-YYYY per ogni mese + "Totale Ore" + "% Presenze"
            Row headerRiepilogo = riepilogo.createRow(0);
            Cell hStudente = headerRiepilogo.createCell(0);
            hStudente.setCellValue("Studente");
            hStudente.setCellStyle(headerStyle);

            for (int m = 0; m < mesi.size(); m++) {
                PresenzeCorsoData.MeseData meseData = mesi.get(m);
                String label = String.format("%02d-%d",
                        meseData.periodo().getMonthValue(),
                        meseData.periodo().getYear());
                Cell cell = headerRiepilogo.createCell(m + 1);
                cell.setCellValue(label);
                cell.setCellStyle(headerStyle);
            }

            Cell hTotale = headerRiepilogo.createCell(mesi.size() + 1);
            hTotale.setCellValue("Totale Ore");
            hTotale.setCellStyle(headerStyle);

            Cell hPercent = headerRiepilogo.createCell(mesi.size() + 2);
            hPercent.setCellValue("% Presenze");
            hPercent.setCellStyle(headerStyle);

            // Righe studenti nel RIEPILOGO
            int rigaIdx = 1;
            for (Studente studente : data.studenti()) {
                Row riga = riepilogo.createRow(rigaIdx++);
                riga.createCell(0).setCellValue(studente.getCognome() + " " + studente.getNome());

                double grandTotal = 0.0;
                double grandOreTotaliCorso = 0.0;
                double grandPresenziatoCorso = 0.0;

                for (int m = 0; m < mesi.size(); m++) {
                    PresenzeCorsoData.MeseData meseData = mesi.get(m);

                    // somma ore presenziate per tutti i giorni del mese
                    double oreMese = meseData.presenze()
                            .getOrDefault(studente.getId(), Collections.emptyMap())
                            .values().stream()
                            .mapToDouble(Double::doubleValue)
                            .sum();

                    riga.createCell(m + 1).setCellValue(oreMese);
                    grandTotal += oreMese;

                    // somma ore totali del mese (denominatore per %)
                    double oreCorsoMese = meseData.oreTotaliPerGiorno().values().stream()
                            .mapToDouble(Double::doubleValue)
                            .sum();
                    grandOreTotaliCorso += oreCorsoMese;
                    grandPresenziatoCorso += oreMese;
                }

                riga.createCell(mesi.size() + 1).setCellValue(grandTotal);

                // % Presenze = presenziato / totale × 100
                String percentuale = grandOreTotaliCorso > 0
                        ? String.format("%.1f%%", (grandPresenziatoCorso / grandOreTotaliCorso) * 100.0)
                        : "0.0%";
                riga.createCell(mesi.size() + 2).setCellValue(percentuale);
            }

            // Adatta larghezza colonne del RIEPILOGO
            for (int i = 0; i <= mesi.size() + 2; i++) {
                riepilogo.autoSizeColumn(i);
            }

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            workbook.write(out);
            return out.toByteArray();
        } catch (java.io.IOException e) {
            throw new RuntimeException("Errore serializzazione XLSX presenze corso", e);
        }
    }

    private CellStyle creaStileHeader(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        Font font = workbook.createFont();
        font.setBold(true);
        style.setFont(font);
        style.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        return style;
    }
}
