package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.dto.response.PresenzaStageResponse;
import it.its_register.backend.model.PresenzaStage;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link PresenzaStage}.
 */
@Mapper(componentModel = "spring")
public interface PresenzaStageMapper {

    /**
     * Converte un'entity {@link PresenzaStage} nel DTO di risposta.
     *
     * @param entity la presenza da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "stage.id", target = "stageId")
    PresenzaStageResponse toDto(PresenzaStage entity);

    @Mapping(source = "stage.id", target = "stageId")
    FirmaPresenzaStageResponse toFirmaDto(PresenzaStage entity);

    List<PresenzaStageResponse> toDtoList(List<PresenzaStage> entities);
}
