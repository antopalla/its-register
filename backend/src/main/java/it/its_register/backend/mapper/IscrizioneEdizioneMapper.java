package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.model.IscrizioneEdizione;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link IscrizioneEdizione}.
 */
@Mapper(componentModel = "spring")
public interface IscrizioneEdizioneMapper {

    /**
     * Converte un'entity {@link IscrizioneEdizione} nel DTO di risposta.
     *
     * @param entity l'iscrizione da mappare
     * @return il DTO con studente ed edizione flat
     */
    @Mapping(source = "studente.id",      target = "studenteId")
    @Mapping(source = "studente.nome",    target = "studenteNome")
    @Mapping(source = "studente.cognome", target = "studenteCognome")
    @Mapping(source = "edizione.id",      target = "edizioneId")
    @Mapping(source = "edizione.nome",    target = "edizioneNome")
    @Mapping(source = "stato",            target = "stato")
    IscrizioneEdizioneResponse toDto(IscrizioneEdizione entity);

    List<IscrizioneEdizioneResponse> toDtoList(List<IscrizioneEdizione> entities);
}
