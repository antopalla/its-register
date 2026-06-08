package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta con i conteggi delle lezioni per stato nelle edizioni attive.
 * Usata dall'endpoint GET /api/lezioni/stats per la dashboard admin.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LezioniStatsResponse {

    /** Numero di lezioni in stato PIANIFICATA nelle edizioni attive. */
    private Long pianificate;

    /** Numero di lezioni in stato IN_CORSO nelle edizioni attive. */
    private Long inCorso;

    /** Numero di lezioni in stato COMPLETATA nelle edizioni attive. */
    private Long completate;
}
