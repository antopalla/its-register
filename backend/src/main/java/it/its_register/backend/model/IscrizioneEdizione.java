package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;

/**
 * Traccia la storicità dell'iscrizione di uno studente a un'edizione.
 * <p>
 * Uno studente può avere più iscrizioni nel tempo (es. ritiro e reintegro
 * in edizioni diverse). No cascade sullo studente: i dati anagrafici
 * devono sopravvivere all'iscrizione per la rendicontazione regionale.
 * </p>
 */
@Entity
@Table(name = "iscrizione_edizione")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class IscrizioneEdizione {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // No cascade: lo studente esiste indipendentemente dall'iscrizione
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "studente_id", nullable = false)
    private Studente studente;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "edizione_id", nullable = false)
    private Edizione edizione;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoIscrizione stato;

    @Column(nullable = false)
    private LocalDate dataIscrizione;

    /** Popolata quando lo stato cambia a RITIRATO, TRASFERITO o COMPLETATO. */
    private LocalDate dataFine;

    /** Descrizione opzionale del motivo di uscita. */
    private String motivoFine;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof IscrizioneEdizione that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
