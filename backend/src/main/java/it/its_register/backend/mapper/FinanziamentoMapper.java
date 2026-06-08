package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.FinanziamentoResponse;
import it.its_register.backend.model.Finanziamento;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Finanziamento}.
 */
@Mapper(componentModel = "spring")
public interface FinanziamentoMapper {

    /**
     * Converte un'entity {@link Finanziamento} nel DTO di risposta.
     *
     * @param entity il finanziamento da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "ente", target = "ente")
    FinanziamentoResponse toDto(Finanziamento entity);

    List<FinanziamentoResponse> toDtoList(List<Finanziamento> entities);
}
