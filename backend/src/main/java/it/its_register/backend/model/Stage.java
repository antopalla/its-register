package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 * Periodo di stage di uno studente di anno 2 presso un'azienda ospitante.
 * <p>
 * Ciclo di vita: ATTIVO → COMPLETATO o INTERROTTO.
 * CASCADE DELETE su PresenzaStage e DiarioBordo: senza stage queste entità
 * non hanno senso d'essere.
 * </p>
 */
@Entity
@Table(name = "stage")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Stage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private LocalDate dataInizio;

    private LocalDate dataFine;

    private Integer oreTotali;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoStage stato;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "studente_id", nullable = false)
    private Studente studente;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "azienda_id", nullable = false)
    private Azienda azienda;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "tutor_aziendale_id")
    private TutorAziendale tutorAziendale;

    @OneToMany(mappedBy = "stage", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<PresenzaStage> presenze = new ArrayList<>();

    @OneToMany(mappedBy = "stage", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<DiarioBordo> vociDiario = new ArrayList<>();

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Stage that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
