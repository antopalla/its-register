package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.AssenzaResponse;
import it.its_register.backend.model.Assenza;
import it.its_register.backend.util.MappingHelper;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Assenza}.
 * <p>
 * Le ore assenza non sono persistite su DB — vengono calcolate a runtime
 * tramite {@link MappingHelper#calcolaOreAssenza(java.time.LocalTime, java.time.LocalTime)}.
 * Il mapping usa un'expression java() diretta per semplicità e leggibilità.
 * </p>
 */
@Mapper(componentModel = "spring")
public interface AssenzaMapper {

    /**
     * Converte un'entity {@link Assenza} nel DTO di risposta.
     * Le ore assenza vengono calcolate dalla differenza degli orari.
     *
     * @param entity l'assenza da mappare
     * @return il DTO con oreAssenza calcolate a runtime
     */
    @Mapping(source = "studente.id",      target = "studenteId")
    @Mapping(source = "studente.nome",    target = "studenteNome")
    @Mapping(source = "studente.cognome", target = "studenteCognome")
    @Mapping(source = "tipo",             target = "tipo")
    @Mapping(target = "oreAssenza",
             expression = "java(entity.getOrarioInizio() != null && entity.getOrarioFine() != null " +
                          "? java.time.temporal.ChronoUnit.MINUTES.between(entity.getOrarioInizio(), entity.getOrarioFine()) / 60.0 : null)")
    AssenzaResponse toDto(Assenza entity);

    List<AssenzaResponse> toDtoList(List<Assenza> entities);
}
