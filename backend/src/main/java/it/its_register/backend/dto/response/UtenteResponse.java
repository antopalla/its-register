package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * Risposta completa con tutti i dati anagrafici — visibile solo agli ADMIN.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UtenteResponse {

    private Long id;
    private String username;
    private String email;
    private String nome;
    private String cognome;
    private String ruolo;
    private boolean attivo;
    private boolean passwordDaModificare;
    private LocalDateTime dataCreazione;

    private String cf;
    private String telefono;
    private LocalDate dataNascita;
    private Integer annoCorso;
    private String specializzazione;
    private Long aziendaId;
    private String aziendaNome;

    /** URL per il download del file credenziali — disponibile 24h dalla creazione. */
    private String downloadUrl;

    /** Monte ore assenza totale (solo per STUDENTE). Null per altri ruoli. */
    private Double oreAssenza;
}
