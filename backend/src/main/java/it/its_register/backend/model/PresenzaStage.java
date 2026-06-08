package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * Presenza giornaliera dello studente in azienda durante lo stage.
 * <p>
 * A differenza delle assenze in aula (logica invertita), la firma stage
 * persiste uno stato giornaliero esplicito: presenza o assenza firmata.
 * CASCADE DELETE con Stage.
 * </p>
 */
@Entity
@Table(name = "presenza_stage")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PresenzaStage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private LocalDate data;

    @Column
    private LocalTime orarioIngresso;

    @Column
    private LocalTime orarioUscita;

    /** true dopo che il tutor aziendale ha firmato la presenza. */
    @Column(nullable = false)
    @Builder.Default
    private boolean firmata = false;

    /** true se la giornata è firmata come presenza, false se firmata come assenza. */
    @Column(nullable = false, columnDefinition = "boolean default true not null")
    @Builder.Default
    private boolean presente = true;

    private String note;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "stage_id", nullable = false)
    private Stage stage;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof PresenzaStage that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
