package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.DocumentoResponse;
import it.its_register.backend.model.Documento;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Documento}.
 */
@Mapper(componentModel = "spring")
public interface DocumentoMapper {

    /**
     * Converte un'entity {@link Documento} nel DTO di risposta.
     * Le FK lezione e modulo sono opzionali (una delle due è null).
     *
     * @param entity il documento da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "lezione.id", target = "lezioneId")
    @Mapping(source = "modulo.id",  target = "moduloId")
    @Mapping(source = "stato",      target = "stato")
    DocumentoResponse toDto(Documento entity);

    List<DocumentoResponse> toDtoList(List<Documento> entities);
}
