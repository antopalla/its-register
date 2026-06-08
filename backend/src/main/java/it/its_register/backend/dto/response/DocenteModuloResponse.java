package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta con i dati di un'assegnazione docente-modulo in un'edizione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DocenteModuloResponse {

    private Long id;
    private Integer oreAssegnate;

    private Long docenteId;
    private String docenteNome;
    private String docenteCognome;

    private Long moduloId;
    private String moduloNome;
    private Integer moduloOreTotali;

    private Long edizioneId;
    private String edizioneNome;
}
