package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.model.DocenteModulo;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link DocenteModulo}.
 */
@Mapper(componentModel = "spring")
public interface DocenteModuloMapper {

    /**
     * Converte un'entity {@link DocenteModulo} nel DTO di risposta.
     *
     * @param entity l'assegnazione da mappare
     * @return il DTO con docente, modulo ed edizione flat
     */
    @Mapping(source = "docente.id",      target = "docenteId")
    @Mapping(source = "docente.nome",    target = "docenteNome")
    @Mapping(source = "docente.cognome", target = "docenteCognome")
    @Mapping(source = "modulo.id",       target = "moduloId")
    @Mapping(source = "modulo.nome",     target = "moduloNome")
    @Mapping(source = "modulo.oreTotali", target = "moduloOreTotali")
    @Mapping(source = "edizione.id",     target = "edizioneId")
    @Mapping(source = "edizione.nome",   target = "edizioneNome")
    DocenteModuloResponse toDto(DocenteModulo entity);

    List<DocenteModuloResponse> toDtoList(List<DocenteModulo> entities);
}
