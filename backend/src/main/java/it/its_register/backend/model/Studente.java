package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.util.ArrayList;
import java.util.List;

/**
 * Studente iscritto a un'edizione del corso ITS.
 * <p>
 * Anno 1: accesso in sola lettura a lezioni, materiali, circolari, voti e presenze proprie.
 * Anno 2: abilitato a compilare il diario di bordo e a chattare con tutor e tutor aziendale.
 * </p>
 */
@Entity
@DiscriminatorValue("STUDENTE")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Studente extends Utente {

    /** 1 = primo anno, 2 = secondo anno (stage abilitato). */
    @Column(name = "anno_corso")
    private Integer annoCorso;

    @OneToMany(mappedBy = "studente", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<IscrizioneEdizione> iscrizioni = new ArrayList<>();

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Studente that)) return false;
        return getId() != null && getId().equals(that.getId());
    }

    @Override
    public int hashCode() {
        return getId() == null ? 0 : getId().hashCode();
    }
}
