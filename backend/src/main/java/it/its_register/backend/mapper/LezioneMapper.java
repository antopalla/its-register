package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.model.Lezione;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Lezione}.
 * <p>
 * Appiattisce modulo ed edizione in campi flat.
 * Lo stato è mappato da {@code statoEnum} (enum) a {@code stato} (String)
 * tramite la conversione automatica MapStruct enum→String.
 * Il campo {@code stato} (oggetto @Transient del pattern State) è escluso.
 * </p>
 */
@Mapper(componentModel = "spring")
public interface LezioneMapper {

    /**
     * Converte una {@link Lezione} nel DTO di risposta.
     *
     * @param entity la lezione da mappare
     * @return il DTO con modulo ed edizione flat
     */
    @Mapping(source = "modulo.id",        target = "moduloId")
    @Mapping(source = "modulo.nome",      target = "moduloNome")
    @Mapping(source = "modulo.oreTotali", target = "moduloOreTotali")
    @Mapping(source = "edizione.id",      target = "edizioneId")
    @Mapping(source = "edizione.nome",    target = "edizioneNome")
    @Mapping(source = "statoEnum",        target = "stato")
    LezioneResponse toDto(Lezione entity);

    /**
     * Converte una lista di {@link Lezione} in una lista di DTO.
     *
     * @param entities la lista di lezioni
     * @return la lista di DTO
     */
    List<LezioneResponse> toDtoList(List<Lezione> entities);
}
