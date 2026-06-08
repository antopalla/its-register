package it.its_register.backend.util;

import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.springframework.stereotype.Component;

/**
 * Utility per la lettura di celle da fogli Excel Apache POI.
 * Centralizza la conversione stringa/numerico condivisa tra
 * {@code UtenteServiceImpl} e {@code ImportazioneServiceImpl}.
 */
@Component
public class ExcelUtils {

    /**
     * Legge il valore testuale di una cella, restituendo {@code null}
     * per celle vuote o di tipo non supportato.
     *
     * @param row la riga Excel
     * @param col indice colonna (0-based)
     * @return il valore stringa della cella, o {@code null}
     */
    public String leggiCella(Row row, int col) {
        Cell cell = row.getCell(col);
        if (cell == null) return null;
        return switch (cell.getCellType()) {
            case STRING  -> cell.getStringCellValue().trim();
            case NUMERIC -> String.valueOf((long) cell.getNumericCellValue());
            default      -> null;
        };
    }
}
