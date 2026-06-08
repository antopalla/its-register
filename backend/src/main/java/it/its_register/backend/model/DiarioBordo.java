package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * Voce del diario di bordo compilata dallo studente durante lo stage.
 * <p>
 * Ciclo di vita: BOZZA → INVIATO → VALIDATO.
 * La validazione con osservazioni viene fatta dal tutor aziendale
 * e pubblica un {@code DiarioBordoValidatoEvent}.
 * CASCADE DELETE con Stage.
 * </p>
 */
@Entity
@Table(name = "diario_bordo")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DiarioBordo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private LocalDate data;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String attivita;

    private LocalTime orarioInizio;
    private LocalTime orarioFine;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoDiarioBordo stato;

    /** Osservazioni aggiunte dal tutor aziendale al momento della validazione. */
    @Column(columnDefinition = "TEXT")
    private String osservazioni;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stage_id", nullable = false)
    private Stage stage;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof DiarioBordo that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
