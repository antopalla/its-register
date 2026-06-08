package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per l'iscrizione di uno studente a un'edizione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class IscrizioneRequest {

    @NotNull(message = "Lo studente è obbligatorio")
    @Positive
    private Long studenteId;
}
