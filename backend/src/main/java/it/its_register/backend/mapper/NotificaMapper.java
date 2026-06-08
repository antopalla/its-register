package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.NotificaResponse;
import it.its_register.backend.model.Notifica;
import it.its_register.backend.model.TipoNotifica;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link Notifica}.
 * <p>
 * Contiene un metodo {@code default} per la conversione del tipo notifica
 * in una label italiana leggibile dal frontend.
 * </p>
 */
@Mapper(componentModel = "spring")
public interface NotificaMapper {

    /**
     * Converte un'entity {@link Notifica} nel DTO di risposta.
     *
     * @param entity la notifica da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "tipo",     target = "tipo")
    @Mapping(source = "priorita", target = "priorita")
    NotificaResponse toDto(Notifica entity);

    List<NotificaResponse> toDtoList(List<Notifica> entities);

    /**
     * Converte il tipo notifica in una label italiana per il frontend.
     * Usa switch expression Java 21 per leggibilità e completezza.
     *
     * @param tipo il tipo di notifica
     * @return la label italiana corrispondente
     */
    default String tipoToLabel(TipoNotifica tipo) {
        if (tipo == null) return null;
        return switch (tipo) {
            case NUOVA_CIRCOLARE          -> "Nuova circolare";
            case VOTO_PUBBLICATO          -> "Voto pubblicato";
            case DIARIO_VALIDATO          -> "Diario validato";
            case ASSENZA_REGISTRATA       -> "Assenza registrata";
            case SOGLIA_ASSENZE_SUPERATA  -> "Soglia assenze superata";
            case LEZIONE_IMMINENTE        -> "Lezione imminente";
            case DIARIO_DA_COMPILARE      -> "Diario da compilare";
            case RESET_PASSWORD_RICHIESTO -> "Richiesta reset password";
            case NUOVO_MESSAGGIO          -> "Nuovo messaggio";
        };
    }
}
