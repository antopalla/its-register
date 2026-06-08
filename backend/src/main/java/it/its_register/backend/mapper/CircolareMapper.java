package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.CircolareResponse;
import it.its_register.backend.model.Circolare;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Circolare}.
 */
@Mapper(componentModel = "spring")
public interface CircolareMapper {

    /**
     * Converte un'entity {@link Circolare} nel DTO di risposta.
     * L'autore è mappato flat (id, username, nome, cognome).
     *
     * @param entity la circolare da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "autore.id",       target = "autoreId")
    @Mapping(source = "autore.username", target = "autoreUsername")
    @Mapping(source = "autore.nome",     target = "autoreNome")
    @Mapping(source = "autore.cognome",  target = "autoreCognome")
    @Mapping(source = "priorita",        target = "priorita")
    CircolareResponse toDto(Circolare entity);

    List<CircolareResponse> toDtoList(List<Circolare> entities);
}
