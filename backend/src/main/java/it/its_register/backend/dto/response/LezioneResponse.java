package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * Risposta con i dati di una lezione — stato come stringa per serializzazione JSON.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LezioneResponse {

    private Long id;
    private LocalDate data;
    private LocalTime orarioInizio;
    private LocalTime orarioFine;
    private String argomento;
    private String esercizi;
    private String stato;

    private Long moduloId;
    private String moduloNome;
    private Integer moduloOreTotali;

    // Edizione flat
    private Long edizioneId;
    private String edizioneNome;

    /**
     * Ore di assenza personali dello studente autenticato per questa lezione.
     * Popolato solo quando il chiamante è STUDENTE (endpoint /api/lezioni/mie).
     * Null per DOCENTE e altri ruoli.
     * Non persistito — calcolato a runtime dalla somma delle assenze registrate.
     */
    private Double oreAssenzaPersonale;
}
