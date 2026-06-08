package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * Payload dedicato alla consultazione del diario da parte del Tutor Aziendale.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TutorAzDiarioEntryResponse {

    private Long id;
    private Long stageId;
    private LocalDate data;
    private String stato;
    private String contenuto;
    private String osservazioni;
}
