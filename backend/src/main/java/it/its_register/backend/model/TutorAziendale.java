package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Tutor aziendale dell'azienda ospitante lo stage.
 * <p>
 * Ha accesso esclusivamente agli studenti in stage assegnati alla propria azienda:
 * firma le presenze giornaliere e valida le voci del diario di bordo.
 * </p>
 * <p>
 * La separazione tra {@code TutorAziendale} e {@link Azienda} permette a
 * un'azienda di avere più tutor aziendali senza duplicare i dati anagrafici.
 * </p>
 */
@Entity
@DiscriminatorValue("TUTOR_AZ")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TutorAziendale extends Utente {

    // No cascade: se il tutor viene disattivato, l'azienda deve sopravvivere
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "azienda_id")
    private Azienda azienda;

    /** Conversazione di gruppo associata allo stage del tutor aziendale. Nullable: non tutte le attivazioni stage producono una conversazione. */
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "conversazione_stage_id")
    private Conversazione conversazioneStage;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof TutorAziendale that)) return false;
        return getId() != null && getId().equals(that.getId());
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
