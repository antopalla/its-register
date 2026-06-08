package it.its_register.backend.dto.response;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Risposta con i dati di una conversazione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ConversazioneResponse {

    private Long id;
    private String tipo;
    private String nome;
    private LocalDateTime dataCreazione;

    @JsonInclude(JsonInclude.Include.NON_NULL)
    private LocalDateTime ultimoMessaggioTimestamp;

    private Long creatoId;
    private String creatoreUsername;

    private List<UtenteRidottoResponse> partecipanti;
}
