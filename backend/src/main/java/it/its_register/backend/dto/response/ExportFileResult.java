package it.its_register.backend.dto.response;

import org.springframework.core.io.Resource;

/**
 * Carrier per il download in streaming di un file export o documento.
 * Non è un DTO serializabile JSON — viene usato internamente tra service e controller
 * per passare il Resource Spring insieme ai metadati necessari per gli header HTTP.
 */
public record ExportFileResult(
        String nomeFile,
        String mimeType,
        Resource resource
) {}
