package it.its_register.backend.dto.request;

import it.its_register.backend.model.TipoDestinatario;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per la specifica di un singolo destinatario di una circolare.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CircolareDestinatarioRequest {

    @NotNull(message = "Il tipo di destinatario è obbligatorio")
    private TipoDestinatario tipo;

    /** Popolato quando tipo = EDIZIONE. */
    private Long edizioneId;

    /** Popolato quando tipo = RUOLO — valore stringa del ruolo (es. "STUDENTE"). */
    private String ruolo;

    /** Popolato quando tipo = UTENTE. */
    private Long utenteId;
}
