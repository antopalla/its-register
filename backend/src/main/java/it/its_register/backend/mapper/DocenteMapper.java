package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Docente;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import java.util.List;

@Mapper(componentModel = "spring")
public interface DocenteMapper {
    @Mapping(target = "downloadUrl", ignore = true)
    @Mapping(target = "annoCorso", ignore = true)
    @Mapping(target = "aziendaId", ignore = true)
    @Mapping(target = "aziendaNome", ignore = true)
    @Mapping(target = "oreAssenza", ignore = true)
    @Mapping(target = "ruolo", expression = "java(\"DOCENTE\")")
    UtenteResponse toDto(Docente entity);

    List<UtenteResponse> toDtoList(List<Docente> entities);
}
