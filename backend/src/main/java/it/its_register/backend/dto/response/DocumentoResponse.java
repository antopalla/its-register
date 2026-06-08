package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta con i dati di un documento caricato.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DocumentoResponse {

    private Long id;
    private String nome;
    private String mimeType;
    private Long dimensione;
    private String stato;

    private Long lezioneId;
    private Long moduloId;
}
