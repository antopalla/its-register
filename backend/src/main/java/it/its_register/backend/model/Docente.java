package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Docente assegnato a uno o più moduli di un'edizione.
 * La relazione con i moduli passa attraverso {@link DocenteModulo},
 * che porta anche le ore assegnate per edizione.
 */
@Entity
@DiscriminatorValue("DOCENTE")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Docente extends Utente {

    /** Area di specializzazione del docente (es. "Informatica", "Elettronica"). */
    private String specializzazione;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Docente that)) return false;
        return getId() != null && getId().equals(that.getId());
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
