package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.model.Modulo;
import org.mapstruct.Mapper;

import java.util.List;

/**
 * Mapper per {@link Modulo}.
 */
@Mapper(componentModel = "spring")
public interface ModuloMapper {

    /**
     * Converte un'entity {@link Modulo} nel DTO di risposta.
     *
     * @param entity il modulo da mappare
     * @return il DTO di risposta
     */
    ModuloResponse toDto(Modulo entity);

    List<ModuloResponse> toDtoList(List<Modulo> entities);
}
