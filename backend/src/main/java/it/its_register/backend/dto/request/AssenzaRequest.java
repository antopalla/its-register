package it.its_register.backend.dto.request;

import it.its_register.backend.model.TipoAssenza;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalTime;

/**
 * DTO per la registrazione di una singola assenza durante una lezione.
 * Usato come elemento della lista in {@link FirmaLezioneRequest}.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AssenzaRequest {

    @NotNull(message = "Lo studente è obbligatorio")
    private Long studenteId;

    @NotNull(message = "Il tipo di assenza è obbligatorio")
    private TipoAssenza tipo;

    /** Richiesto per RITARDO (ora di ingresso effettivo) e USCITA_ANT. */
    private LocalTime orarioInizio;

    /** Richiesto per USCITA_ANT (ora di uscita anticipata). */
    private LocalTime orarioFine;

    private String note;
}
