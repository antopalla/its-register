package it.its_register.backend.dto.request;

import it.its_register.backend.model.TipoConversazione;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * DTO per la creazione di una conversazione (diretta o di gruppo).
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ConversazioneRequest {

    @NotNull(message = "Il tipo di conversazione è obbligatorio")
    private TipoConversazione tipo;

    /** Nome del gruppo — obbligatorio per GRUPPO, ignorato per DIRETTA. */
    private String nome;

    /** ID degli utenti da aggiungere alla conversazione. */
    private List<Long> partecipantiIds;
}
