package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.PasswordResetRequestResponse;
import it.its_register.backend.model.PasswordResetRequest;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per {@link PasswordResetRequest}.
 */
@Mapper(componentModel = "spring")
public interface PasswordResetRequestMapper {

    /**
     * Converte un'entity {@link PasswordResetRequest} nel DTO di risposta.
     *
     * @param entity la richiesta di reset da mappare
     * @return il DTO con dati utente flat
     */
    @Mapping(source = "utente.id",       target = "utenteId")
    @Mapping(source = "utente.username", target = "utenteUsername")
    @Mapping(source = "utente.nome",     target = "utenteNome")
    @Mapping(source = "utente.cognome",  target = "utenteCognome")
    @Mapping(source = "stato",           target = "stato")
    PasswordResetRequestResponse toDto(PasswordResetRequest entity);

    List<PasswordResetRequestResponse> toDtoList(List<PasswordResetRequest> entities);
}
