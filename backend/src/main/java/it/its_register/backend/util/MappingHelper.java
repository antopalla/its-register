package it.its_register.backend.util;

import it.its_register.backend.model.StatoLezioneEnum;
import org.mapstruct.Named;
import org.springframework.stereotype.Component;

import java.time.LocalTime;
import java.time.temporal.ChronoUnit;

/**
 * Helper per le trasformazioni riusabili nei mapper MapStruct.
 * <p>
 * È un {@code @Component} Spring normale — NON un'interfaccia {@code @Mapper}.
 * I mapper che usano questi metodi devono dichiarare {@code uses = {MappingHelper.class}}.
 * </p>
 */
@Component
public class MappingHelper {

    /**
     * Converte uno {@link StatoLezioneEnum} nella stringa corrispondente per i response DTO.
     *
     * @param stato l'enum dello stato lezione
     * @return il nome dell'enum come stringa, null se lo stato è null
     */
    @Named("statoLezioneToString")
    public String statoLezioneToString(StatoLezioneEnum stato) {
        return stato != null ? stato.name() : null;
    }

    /**
     * Calcola le ore di assenza dalla differenza tra orario fine e orario inizio.
     * Questo valore non è mai persistito su DB — viene sempre calcolato a runtime.
     *
     * @param inizio orario di inizio dell'assenza o del ritardo
     * @param fine   orario di fine dell'assenza o del ritardo
     * @return ore di assenza come double, null se uno dei due orari è null
     */
    @Named("calcolaOreAssenza")
    public Double calcolaOreAssenza(LocalTime inizio, LocalTime fine) {
        if (inizio == null || fine == null) return null;
        return ChronoUnit.MINUTES.between(inizio, fine) / 60.0;
    }

    /**
     * Restituisce il discriminatore SINGLE_TABLE di un'entity Utente come stringa ruolo.
     * Usato nel mapping verso {@link it.its_register.backend.dto.response.UtenteRidottoResponse}.
     *
     * @param discriminatoreClass la classe concreta dell'utente
     * @return il valore del discriminatore (es. "STUDENTE", "TUTOR")
     */
    @Named("discriminatoreToRuolo")
    public String discriminatoreToRuolo(Class<?> discriminatoreClass) {
        if (discriminatoreClass == null) return null;
        var dv = discriminatoreClass.getAnnotation(jakarta.persistence.DiscriminatorValue.class);
        return dv != null ? dv.value() : "ADMIN";
    }
}
