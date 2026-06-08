package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * Risposta con i dati di un'iscrizione studente-edizione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class IscrizioneEdizioneResponse {

    private Long id;
    private String stato;
    private LocalDate dataIscrizione;
    private LocalDate dataFine;
    private String motivoFine;

    private Long studenteId;
    private String studenteNome;
    private String studenteCognome;

    private Long edizioneId;
    private String edizioneNome;
}
