package it.its_register.backend.pattern.strategy;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

/**
 * Dati aggregati per la Strategy {@link RiepilogoDocentiXlsxStrategy}.
 * <p>
 * Contiene la matrice ore previste vs svolte per ogni coppia docente-modulo,
 * aggregata per data specifica secondo il formato RIEPILOGO_Ore_Svolte_Docenti.
 * Tutti i campi sono valori primitivi o plain Java — nessun riferimento a
 * entità JPA, per sicurezza nel thread asincrono di export (no session required).
 * </p>
 *
 * @param docentiModuli       lista coppie (Docente, Modulo) dell'edizione come DTO plain
 * @param orePreviste         mappa chiave="{docenteId}_{moduloId}" --> ore totali previste
 * @param oreSvoltePerData    mappa chiave="{docenteId}_{moduloId}" --> (data --> ore svolte)
 */
public record RiepilogoDocentiData(
        List<Riga> docentiModuli,
        Map<String, Integer> orePreviste,
        Map<String, Map<LocalDate, Double>> oreSvoltePerData
) {

    /**
     * Coppia docente-modulo come plain DTO — nessun proxy JPA.
     *
     * @param docenteId    ID del docente
     * @param nomeCompleto cognome + nome del docente
     * @param moduloId     ID del modulo
     * @param moduloNome   nome del modulo
     */
    public record Riga(
            Long docenteId,
            String nomeCompleto,
            Long moduloId,
            String moduloNome
    ) {
        /** Chiave composita usata nelle mappe {@code orePreviste} e {@code oreSvoltePerData}. */
        public String chiave() {
            return docenteId + "_" + moduloId;
        }
    }
}
