package it.its_register.backend.pattern.strategy;

import it.its_register.backend.model.Studente;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

/**
 * Dati aggregati per la Strategy {@link PresenzeMensiliXlsxStrategy}.
 * <p>
 * Contiene la struttura matriciale mensile: per ogni studente, la lista
 * delle ore presenziate o assenze per ogni giorno con lezione.
 * La logica di calcolo (ore lezione - ore assenza) è nel {@code PresenzaService}.
 * </p>
 *
 * @param studenti            lista degli studenti dell'edizione ordinata per cognome
 * @param giorniConLezione    date dei giorni in cui c'era almeno una lezione
 * @param presenze            mappa studenteId --> (data --> ore presenziate, 0.0 se assente)
 * @param nomeTutor           nome del tutor da inserire nella riga finale del foglio
 */
public record PresenzeMensiliData(
        List<Studente> studenti,
        List<LocalDate> giorniConLezione,
        Map<Long, Map<LocalDate, Double>> presenze,
        String nomeTutor
) {}
