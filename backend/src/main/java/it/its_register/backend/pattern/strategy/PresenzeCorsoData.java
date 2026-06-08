package it.its_register.backend.pattern.strategy;

import it.its_register.backend.model.Studente;

import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;
import java.util.Map;

/**
 * Dati aggregati per la Strategy {@link PresenzeMensiliXlsxStrategy} — export multi-mese.
 * <p>
 * Sostituisce {@link PresenzeMensiliData} (record single-month) quando si esporta
 * l'intero corso: un foglio XLSX per ogni mese con lezioni completate, più un foglio
 * riepilogativo {@code RIEPILOGO} con i totali per studente.
 * </p>
 *
 * @param studenti   lista degli studenti attivi dell'edizione, ordinata per cognome
 * @param mesi       lista dei mesi con almeno una lezione COMPLETATA, ordinata per
 *                   {@link YearMonth} crescente; lista vuota se nessuna lezione è completata
 * @param nomeTutor  nome del tutor da inserire nella riga finale di ogni foglio mensile
 */
public record PresenzeCorsoData(
        List<Studente> studenti,
        List<MeseData> mesi,
        String nomeTutor
) {

    /**
     * Dati aggregati per un singolo mese del corso.
     *
     * @param periodo              anno-mese di riferimento (es. {@code YearMonth.of(2025, 3)})
     * @param giorniConLezione     date ordinate asc in cui c'era almeno una lezione COMPLETATA
     * @param presenze             mappa {@code studenteId --> (data --> orePresenziate)}; il valore
     *                             è 0.0 se lo studente era assente per l'intera lezione
     * @param oreTotaliPerGiorno   mappa {@code data --> ore totali della lezione in quel giorno};
     *                             usata per il calcolo della percentuale presenze nel RIEPILOGO
     */
    public record MeseData(
            YearMonth periodo,
            List<LocalDate> giorniConLezione,
            Map<Long, Map<LocalDate, Double>> presenze,
            Map<LocalDate, Double> oreTotaliPerGiorno
    ) {}
}
