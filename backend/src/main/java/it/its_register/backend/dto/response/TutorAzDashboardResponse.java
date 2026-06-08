package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Contatori backend per la dashboard Tutor Aziendale.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TutorAzDashboardResponse {

    private int presenzeDaFirmare;
    private int diariDaValidare;
}
