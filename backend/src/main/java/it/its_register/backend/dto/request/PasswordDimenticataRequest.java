package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per la richiesta di reset password dimenticata.
 * La risposta è sempre HTTP 200 indipendentemente dall'esistenza dell'username,
 * per evitare username enumeration (PRD §4.5).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PasswordDimenticataRequest {

    @NotBlank(message = "L'username è obbligatorio")
    private String username;
}
