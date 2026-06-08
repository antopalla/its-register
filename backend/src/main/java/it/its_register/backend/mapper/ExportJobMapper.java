package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.ExportJobResponse;
import it.its_register.backend.dto.response.ExportJobStatusResponse;
import it.its_register.backend.model.ExportJob;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

/**
 * Mapper per {@link ExportJob}.
 * Due viste: risposta iniziale (202 Accepted) e risposta di stato
 * usata dal fallback REST al reconnect WebSocket.
 */
@Mapper(componentModel = "spring")
public interface ExportJobMapper {

    /**
     * Converte un {@link ExportJob} nella risposta iniziale HTTP 202.
     *
     * @param entity il job appena creato in stato PENDING
     * @return il DTO con jobId e stato PENDING
     */
    @Mapping(source = "id",    target = "jobId")
    @Mapping(source = "stato", target = "stato")
    ExportJobResponse toResponse(ExportJob entity);

    /**
     * Converte un {@link ExportJob} nella risposta di stato.
     * Usata dal fallback REST al reconnect WebSocket e dall'endpoint
     * GET /{jobId}/status.
     *
     * @param entity il job con stato aggiornato
     * @return il DTO con stato, errore e data completamento
     */
    @Mapping(source = "id",    target = "jobId")
    @Mapping(source = "stato", target = "stato")
    ExportJobStatusResponse toStatusResponse(ExportJob entity);
}
