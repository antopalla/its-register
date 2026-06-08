package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.util.List;

/**
 * Risposta con il dettaglio completo di un'azienda ospitante:
 * tutor aziendali associati e stage con dati studente.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AziendaDetailResponse {

    private Long id;
    private String ragioneSociale;
    private String pIva;
    private String sedeLegale;
    private String referente;
    private String telefono;
    private String email;

    private List<TutorAziendaleInfo> tutorAziendali;
    private List<StageInfo> stage;

    /**
     * Informazioni essenziali di un tutor aziendale associato all'azienda.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class TutorAziendaleInfo {
        /** Identificatore univoco del tutor aziendale. */
        private Long id;
        /** Nome del tutor aziendale. */
        private String nome;
        /** Cognome del tutor aziendale. */
        private String cognome;
    }

    /**
     * Informazioni di uno stage con dati del relativo studente.
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class StageInfo {
        /** Identificatore univoco dello stage. */
        private Long id;
        /** Stato dello stage (es. ATTIVO, COMPLETATO, INTERROTTO). */
        private String stato;
        /** Data di inizio dello stage. */
        private LocalDate dataInizio;
        /** Data di fine dello stage. */
        private LocalDate dataFine;
        /** Ore totali previste per lo stage. */
        private Integer oreTotali;
        /** ID del tutor aziendale assegnato allo stage (nullable). */
        private Long tutorAziendaleId;
        /** ID dello studente in stage. */
        private Long studenteId;
        /** Nome dello studente in stage. */
        private String studenteNome;
        /** Cognome dello studente in stage. */
        private String studenteCognome;
        /** Anno di corso dello studente (1 o 2). */
        private Integer annoCorso;
    }
}
