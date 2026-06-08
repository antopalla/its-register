package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.lang.Nullable;

import java.util.List;

/**
 * Risposta all'import massivo di utenti da file siciliafse1420.
 * HTTP 422 se la lista errori non è vuota; HTTP 200 se presenti solo avvertimenti (righe saltate).
 * {@code zipUrlPersonale} è non null dopo un import Personale riuscito;
 * {@code zipUrlStudenti} è non null dopo un import Partecipanti riuscito; entrambi null quando importati == 0.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ImportResultResponse {

    private int totaleRighe;
    private int importati;
    private List<ImportErrorDetail> errori;
    private List<ImportWarningDetail> avvertimenti;
    @Nullable private String zipUrlPersonale;
    @Nullable private String zipUrlStudenti;

    /**
     * Dettaglio di un singolo errore di importazione.
     *
     * @param riga      numero di riga nel file sorgente (1-based)
     * @param campo     nome del campo che ha causato l'errore
     * @param messaggio descrizione dell'errore
     */
    public record ImportErrorDetail(int riga, String campo, String messaggio) {}

    /**
     * Dettaglio di una riga saltata durante l'importazione (ruolo non mappato).
     *
     * @param riga          numero di riga nel file sorgente (1-based)
     * @param ruoloRilevato valore della cella ruolo non mappabile trovato nella riga
     * @param messaggio     descrizione del motivo per cui la riga è stata saltata
     */
    public record ImportWarningDetail(int riga, String ruoloRilevato, String messaggio) {}
}
