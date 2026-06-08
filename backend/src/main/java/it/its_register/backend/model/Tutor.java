package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Tutor interno dell'istituto.
 * Gestisce presenze, calendario lezioni, circolari e può creare conversazioni di gruppo.
 */
@Entity
@DiscriminatorValue("TUTOR")
@Getter
@Setter
@Builder
@AllArgsConstructor
public class Tutor extends Utente {

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Tutor that)) return false;
        return getId() != null && getId().equals(that.getId());
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
