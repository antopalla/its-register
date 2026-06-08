package it.its_register.backend.pattern.strategy;

import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.Modulo;

import java.util.List;
import java.util.Map;

/**
 * Dati aggregati per la Strategy {@link CalendarioXlsxStrategy}.
 * <p>
 * Contiene le lezioni pianificate/completate dell'edizione con i moduli e la
 * mappa di risoluzione docente per lezione, nel formato richiesto per l'import
 * su piattaforma siciliafse1420
 * (Modello_per_l_importazione_del_calendario).
 * </p>
 *
 * @param lezioni               lista delle lezioni pianificate/completate, ordinata per data
 * @param moduli                lista dei moduli dell'edizione con i relativi docenti assegnati
 * @param moduloIdToDocenteCf   mappa moduloId --> codice fiscale del docente assegnato;
 *                              valore stringa vuota se il CF non è disponibile
 * @param tutoreCf              codice fiscale del tutor che ha avviato/firmato almeno una lezione;
 *                              stringa vuota se nessuna lezione ha un tutore assegnato
 */
public record CalendarioData(
        List<Lezione> lezioni,
        List<Modulo> moduli,
        Map<Long, String> moduloIdToDocenteCf,
        String tutoreCf
) {}
