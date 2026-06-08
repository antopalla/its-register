package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Risposta con l'URL per il download del file credenziali.
 * Il file è disponibile per 24 ore dalla creazione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CredenzialDownloadResponse {

    /** URL relativo per il download: /api/users/{id}/credenziali */
    private String downloadUrl;

    /** Scadenza in ore dalla creazione (di default 24). */
    private int scadenzaOre;
}
