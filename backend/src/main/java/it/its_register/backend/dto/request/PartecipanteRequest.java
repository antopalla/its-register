package it.its_register.backend.dto.request;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per l'aggiunta di un partecipante a una conversazione di gruppo.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PartecipanteRequest {

    @NotNull(message = "L'utente è obbligatorio")
    @Positive
    private Long utenteId;
}
