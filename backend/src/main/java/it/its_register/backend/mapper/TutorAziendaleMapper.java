package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.TutorAziendale;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import java.util.List;

@Mapper(componentModel = "spring")
public interface TutorAziendaleMapper {
    @Mapping(target = "downloadUrl", ignore = true)
    @Mapping(target = "annoCorso", ignore = true)
    @Mapping(target = "specializzazione", ignore = true)
    @Mapping(target = "oreAssenza", ignore = true)
    @Mapping(target = "aziendaId", source = "azienda.id")
    @Mapping(target = "aziendaNome", source = "azienda.ragioneSociale")
    @Mapping(target = "ruolo", expression = "java(\"TUTOR_AZ\")")
    UtenteResponse toDto(TutorAziendale entity);

    List<UtenteResponse> toDtoList(List<TutorAziendale> entities);
}
