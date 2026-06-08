package it.its_register.backend.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per la validazione di una voce del diario di bordo da parte del tutor aziendale.
 * Le osservazioni sono opzionali.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ValidaDiarioBordoRequest {

    /** Osservazioni del tutor aziendale — opzionali. */
    private String osservazioni;
}
