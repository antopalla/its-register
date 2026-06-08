package it.its_register.backend.pattern.strategy;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.model.Lezione;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Component;

import java.io.ByteArrayOutputStream;
import java.time.temporal.ChronoUnit;

/**
 * Strategy che produce il file XLSX nel formato
 * Modello_per_l_importazione_del_calendario_su_siciliafse1420.
 * <p>
 * Una riga per ogni lezione pianificata/completata con le colonne esatte
 * richieste dalla piattaforma regionale: GIORNO, MESE, ANNO, ORA, MINUTO,
 * DURATA, IDCORSO, STAGE, CF_Docente, IdModulo, idSede, CF_Codocente, CF_Tutor.
 * Pronto per l'import diretto sulla piattaforma regionale.
 * </p>
 */
@Component
public class CalendarioXlsxStrategy implements ExportStrategy<CalendarioData> {

    private static final String[] HEADERS = {
        "GIORNO", "MESE", "ANNO", "ORA", "MINUTO", "DURATA",
        "IDCORSO", "STAGE", "CF_Docente", "IdModulo", "idSede",
        "CF_Codocente", "CF_Tutor"
    };

    @Override
    public byte[] serialize(CalendarioData data, ExportConfig config) {
        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("Calendario");
            CellStyle headerStyle = creaStileHeader(workbook);

            // Riga 0: header con stile bold
            Row rigaHeader = sheet.createRow(0);
            for (int i = 0; i < HEADERS.length; i++) {
                Cell cell = rigaHeader.createCell(i);
                cell.setCellValue(HEADERS[i]);
                cell.setCellStyle(headerStyle);
            }

            // Righe dati: una per lezione
            int rigaIdx = 1;
            for (Lezione lezione : data.lezioni()) {
                Row riga = sheet.createRow(rigaIdx++);

                int giorno = lezione.getData().getDayOfMonth();
                int mese   = lezione.getData().getMonthValue();
                int anno   = lezione.getData().getYear();
                int ora    = lezione.getOrarioInizio().getHour();
                int minuto = lezione.getOrarioInizio().getMinute();
                long durata = ChronoUnit.MINUTES.between(
                        lezione.getOrarioInizio(), lezione.getOrarioFine());

                Long moduloId = lezione.getModulo() != null ? lezione.getModulo().getId() : null;
                String cfDocente = moduloId != null
                        ? data.moduloIdToDocenteCf().getOrDefault(moduloId, "")
                        : "";

                // Colonne numeriche: GIORNO, MESE, ANNO, ORA, MINUTO, DURATA
                riga.createCell(0).setCellValue(giorno);
                riga.createCell(1).setCellValue(mese);
                riga.createCell(2).setCellValue(anno);
                riga.createCell(3).setCellValue(ora);
                riga.createCell(4).setCellValue(minuto);
                riga.createCell(5).setCellValue((int) durata);

                // IDCORSO: edizioneId come numero
                riga.createCell(6).setCellValue(config.edizioneId());

                // Colonne stringa
                riga.createCell(7).setCellValue("N");             // STAGE
                riga.createCell(8).setCellValue(cfDocente);       // CF_Docente
                riga.createCell(9).setCellValue(                  // IdModulo
                        moduloId != null ? (double) moduloId : 0L);
                riga.createCell(10).setCellValue(1);               // idSede = 1 (sede principale)
                riga.createCell(11).setCellValue("");             // CF_Codocente (opzionale)
                riga.createCell(12).setCellValue(data.tutoreCf()); // CF_Tutor
            }

            // Auto-size tutte le 13 colonne
            for (int i = 0; i < HEADERS.length; i++) {
                sheet.autoSizeColumn(i);
            }

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            workbook.write(out);
            return out.toByteArray();
        } catch (java.io.IOException e) {
            throw new RuntimeException("Errore serializzazione XLSX calendario", e);
        }
    }

    private CellStyle creaStileHeader(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        Font font = workbook.createFont();
        font.setBold(true);
        style.setFont(font);
        style.setFillForegroundColor(IndexedColors.LIGHT_GREEN.getIndex());
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        return style;
    }
}
