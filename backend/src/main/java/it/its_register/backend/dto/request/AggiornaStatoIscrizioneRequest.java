package it.its_register.backend.dto.request;

import it.its_register.backend.model.StatoIscrizione;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per l'aggiornamento dello stato di un'iscrizione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AggiornaStatoIscrizioneRequest {

    @NotNull(message = "Il nuovo stato è obbligatorio")
    private StatoIscrizione stato;

    /** Motivo dell'uscita — obbligatorio se stato = RITIRATO o TRASFERITO. */
    private String motivoFine;
}
