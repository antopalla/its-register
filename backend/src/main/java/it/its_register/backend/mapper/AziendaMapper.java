package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.model.Azienda;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Azienda}.
 */
@Mapper(componentModel = "spring")
public interface AziendaMapper {

    /**
     * Converte un'entity {@link Azienda} nel DTO di risposta.
     * Il campo pIva richiede mapping esplicito: Lombok genera getPIva()
     * e MapStruct lo interpreta come proprietà "PIva".
     *
     * @param entity l'azienda da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "PIva", target = "pIva")
    AziendaResponse toDto(Azienda entity);

    List<AziendaResponse> toDtoList(List<Azienda> entities);
}
