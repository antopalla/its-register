package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per l'aggiornamento di argomento ed esercizi di una lezione — DOCENTE.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ArgomentoRequest {

    @NotBlank(message = "L'argomento è obbligatorio")
    @Size(max = 500)
    private String argomento;

    /** Esercizi assegnati per la lezione — opzionale, max 1000 caratteri. */
    @Size(max = 1000)
    private String esercizi;
}
