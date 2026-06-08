package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalTime;

/**
 * Assenza (o ritardo / uscita anticipata) registrata per uno studente durante una lezione.
 * <p>
 * Le presenze seguono una logica invertita: si registrano solo le anomalie,
 * non le presenze normali. Questo riduce drasticamente i record su DB.
 * </p>
 * <p>
 * IMPORTANTE: {@code oreAssenza} non è mai persistita — è sempre calcolata
 * a runtime da {@code orarioInizio} e {@code orarioFine}.
 * </p>
 * <p>
 * Cascade dalla Lezione (DELETE): senza lezione l'assenza non ha senso.
 * NO cascade dallo Studente: le assenze sono dati di rendicontazione regionale
 * e devono sopravvivere alla disattivazione dello studente (siciliafse1420).
 * </p>
 */
@Entity
@Table(name = "assenza")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Assenza {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TipoAssenza tipo;

    /** Ora di inizio anomalia — per RITARDO è l'ora di ingresso effettivo. */
    @Column(nullable = false)
    private LocalTime orarioInizio;

    /** Ora di fine anomalia — per USCITA_ANT è l'ora di uscita anticipata. */
    @Column(nullable = false)
    private LocalTime orarioFine;

    private String note;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "lezione_id", nullable = false)
    private Lezione lezione;

    // No cascade: le assenze sopravvivono alla disattivazione dello studente
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "studente_id", nullable = false)
    private Studente studente;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Assenza that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
