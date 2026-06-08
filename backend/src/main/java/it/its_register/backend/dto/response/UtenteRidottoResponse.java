package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta ridotta con i campi minimi — per tutti i ruoli tranne ADMIN.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UtenteRidottoResponse {

    private Long id;
    private String username;
    private String nome;
    private String cognome;
    private String ruolo;
}
