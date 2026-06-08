package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.MessageResponse;
import it.its_register.backend.model.Messaggio;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.Named;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * Mapper per {@link Messaggio}.
 */
@Mapper(componentModel = "spring")
public interface MessaggioMapper {

    /**
     * Converte un'entity {@link Messaggio} nel DTO di risposta WebSocket.
     * Il campo {@code timestamp} viene formattato come ISO-8601 String per
     * garantire la compatibilità con il client Flutter indipendentemente
     * dalla configurazione Jackson del WebSocket message converter.
     *
     * @param entity il messaggio da mappare
     * @return il record MessageResponse
     */
    @Mapping(source = "conversazione.id",   target = "conversazioneId")
    @Mapping(source = "mittente.id",        target = "mittenteId")
    @Mapping(source = "mittente.username",  target = "mittenteUsername")
    @Mapping(source = "timestamp",          target = "timestamp", qualifiedByName = "localDateTimeToIso")
    MessageResponse toDto(Messaggio entity);

    List<MessageResponse> toDtoList(List<Messaggio> entities);

    /**
     * Formatta un {@code LocalDateTime} come stringa ISO-8601.
     * Esempio: {@code "2026-05-20T10:30:00"}.
     */
    @Named("localDateTimeToIso")
    default String localDateTimeToIso(LocalDateTime dt) {
        if (dt == null) return null;
        return dt.format(DateTimeFormatter.ISO_LOCAL_DATE_TIME);
    }
}
