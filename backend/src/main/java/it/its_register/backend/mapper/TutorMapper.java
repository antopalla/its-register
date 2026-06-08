package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Tutor;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import java.util.List;

/**
 * Mapper specifico per {@link Tutor} — popola il campo {@code ruolo} con il valore
 * fisso {@code "TUTOR"} e ignora i campi non pertinenti al profilo del tutor interno
 * (anno corso, specializzazione, dati azienda, ore assenza).
 */
@Mapper(componentModel = "spring")
public interface TutorMapper {

    /**
     * Converte un {@link Tutor} nel DTO con il ruolo correttamente impostato.
     *
     * @param entity il tutor da mappare
     * @return il DTO con ruolo {@code "TUTOR"} e i campi specifici del tutor valorizzati
     */
    @Mapping(target = "downloadUrl", ignore = true)
    @Mapping(target = "annoCorso", ignore = true)
    @Mapping(target = "specializzazione", ignore = true)
    @Mapping(target = "aziendaId", ignore = true)
    @Mapping(target = "aziendaNome", ignore = true)
    @Mapping(target = "oreAssenza", ignore = true)
    @Mapping(target = "ruolo", expression = "java(\"TUTOR\")")
    UtenteResponse toDto(Tutor entity);

    /**
     * Converte una lista di {@link Tutor} in una lista di DTO.
     *
     * @param entities la lista di tutor da mappare
     * @return la lista di DTO corrispondenti
     */
    List<UtenteResponse> toDtoList(List<Tutor> entities);
}
