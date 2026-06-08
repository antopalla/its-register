package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Studente;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper specifico per {@link Studente} — popola i campi specifici (annoCorso, cf, ecc.)
 * che il mapper base {@link UtenteMapper} ignora.
 */
@Mapper(componentModel = "spring")
public interface StudenteMapper {

    /**
     * Converte uno {@link Studente} nel DTO completo con i campi specifici.
     *
     * @param entity lo studente da mappare
     * @return il DTO completo con annoCorso, cf, dataNascita, telefono
     */
    @Mapping(target = "downloadUrl",     ignore = true)
    @Mapping(target = "specializzazione", ignore = true)
    @Mapping(target = "aziendaId",       ignore = true)
    @Mapping(target = "aziendaNome",     ignore = true)
    @Mapping(target = "ruolo",           expression = "java(\"STUDENTE\")")
    UtenteResponse toDto(Studente entity);

    List<UtenteResponse> toDtoList(List<Studente> entities);
}
