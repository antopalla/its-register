package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Risposta con i dati di una richiesta di reset password.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PasswordResetRequestResponse {

    private Long id;
    private String stato;
    private LocalDateTime dataRichiesta;
    private LocalDateTime dataCompletamento;

    private Long utenteId;
    private String utenteUsername;
    private String utenteNome;
    private String utenteCognome;
}
