package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta con i dati di un'edizione del corso.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EdizioneResponse {

    private Long id;
    private String nome;
    private String annoAccademico;
    private String stato;

    private Long finanziamentoId;
    private String finanziamentoCodiceBando;
}
