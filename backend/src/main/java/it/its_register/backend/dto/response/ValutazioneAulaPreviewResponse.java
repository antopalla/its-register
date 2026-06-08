package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * Risposta dell'endpoint di anteprima valutazione aula.
 * Contiene le righe per studente e il riepilogo aggregato.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ValutazioneAulaPreviewResponse {

    private List<StudenteValutazioneRow> rows;
    private RiepilogoAula riepilogo;
}
