package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.model.Edizione;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Edizione}.
 */
@Mapper(componentModel = "spring")
public interface EdizioneMapper {

    /**
     * Converte un'entity {@link Edizione} nel DTO di risposta.
     *
     * @param entity l'edizione da mappare
     * @return il DTO con finanziamento flat
     */
    @Mapping(source = "finanziamento.id",          target = "finanziamentoId")
    @Mapping(source = "finanziamento.codiceBando",  target = "finanziamentoCodiceBando")
    @Mapping(source = "stato",                      target = "stato")
    EdizioneResponse toDto(Edizione entity);

    List<EdizioneResponse> toDtoList(List<Edizione> entities);
}
