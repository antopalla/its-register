package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.DiarioBordoResponse;
import it.its_register.backend.model.DiarioBordo;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link DiarioBordo}.
 */
@Mapper(componentModel = "spring")
public interface DiarioBordoMapper {

    /**
     * Converte un'entity {@link DiarioBordo} nel DTO di risposta.
     *
     * @param entity la voce del diario da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "stage.id", target = "stageId")
    @Mapping(source = "stato",    target = "stato")
    DiarioBordoResponse toDto(DiarioBordo entity);

    List<DiarioBordoResponse> toDtoList(List<DiarioBordo> entities);
}
