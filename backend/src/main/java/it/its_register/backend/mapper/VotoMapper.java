package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.VotoResponse;
import it.its_register.backend.model.Voto;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Voto}.
 */
@Mapper(componentModel = "spring")
public interface VotoMapper {

    /**
     * Converte un'entity {@link Voto} nel DTO di risposta.
     *
     * @param entity il voto da mappare
     * @return il DTO con modulo e studente flat
     */
    @Mapping(source = "studente.id",      target = "studenteId")
    @Mapping(source = "studente.nome",    target = "studenteNome")
    @Mapping(source = "studente.cognome", target = "studenteCognome")
    @Mapping(source = "modulo.id",        target = "moduloId")
    @Mapping(source = "modulo.nome",      target = "moduloNome")
    @Mapping(source = "tipo",             target = "tipo")
    VotoResponse toDto(Voto entity);

    List<VotoResponse> toDtoList(List<Voto> entities);
}
