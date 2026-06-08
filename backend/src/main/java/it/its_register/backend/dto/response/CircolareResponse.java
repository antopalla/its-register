package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Risposta con i dati di una circolare.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CircolareResponse {

    private Long id;
    private String titolo;
    private String corpo;
    private LocalDateTime dataPubblicazione;
    private String priorita;

    private Long autoreId;
    private String autoreUsername;
    private String autoreNome;
    private String autoreCognome;
}
