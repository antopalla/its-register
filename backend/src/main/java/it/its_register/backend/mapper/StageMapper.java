package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.model.Stage;
import org.mapstruct.AfterMapping;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;

import java.util.List;

/**
 * Mapper per {@link Stage}.
 */
@Mapper(componentModel = "spring")
public interface StageMapper {

    /**
     * Converte un'entity {@link Stage} nel DTO di risposta.
     *
     * @param entity lo stage da mappare
     * @return il DTO con studente, azienda e tutor aziendale flat
     */
    @Mapping(source = "studente.id",           target = "studenteId")
    @Mapping(source = "studente.nome",         target = "studenteNome")
    @Mapping(source = "studente.cognome",      target = "studenteCognome")
    @Mapping(source = "azienda.id",            target = "aziendaId")
    @Mapping(source = "azienda.ragioneSociale", target = "aziendaNome")
    @Mapping(source = "tutorAziendale.id",     target = "tutorAziendaleId")
    @Mapping(source = "tutorAziendale.nome",   target = "tutorAziendaleNome")
    @Mapping(source = "stato",                 target = "stato")
    StageResponse toDto(Stage entity);

    List<StageResponse> toDtoList(List<Stage> entities);

    @AfterMapping
    default void calcolaOreEffettuate(Stage entity, @MappingTarget StageResponse dto) {
        int minuti = entity.getPresenze().stream()
            .filter(p -> p.isFirmata() && p.isPresente()
                && p.getOrarioIngresso() != null && p.getOrarioUscita() != null)
            .mapToInt(p -> (int) java.time.temporal.ChronoUnit.MINUTES
                .between(p.getOrarioIngresso(), p.getOrarioUscita()))
            .sum();
        dto.setOreEffettuate(minuti / 60);
    }
}
