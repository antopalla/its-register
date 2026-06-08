package it.its_register.backend.dto.request;

import it.its_register.backend.model.TipoExport;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per la richiesta di avvio di un export asincrono.
 * Definizione completa in FASE 6 — questo stub è sufficiente per CommandFactory.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ExportRequest {

    @NotNull(message = "Il tipo di export è obbligatorio")
    private TipoExport tipo;

    @NotNull(message = "L'edizione è obbligatoria")
    @Positive
    private Long edizioneId;

    /** Mese di riferimento (1-12) — richiesto per PRESENZE_MENSILI. */
    private Integer mese;

    /** Anno di riferimento — richiesto per PRESENZE_MENSILI e RIEPILOGO_DOCENTI. */
    private Integer anno;
}
