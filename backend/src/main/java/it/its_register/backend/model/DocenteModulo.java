package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Assegnazione di un docente a un modulo nell'ambito di una specifica edizione.
 * <p>
 * Sostituisce la relazione N:M generica tra Edizione e Docente, aggiungendo
 * il numero di ore assegnate come attributo della relazione.
 * CASCADE DELETE con Edizione: se l'edizione viene eliminata, le assegnazioni
 * docente-modulo perdono senso.
 * </p>
 */
@Entity
@Table(name = "docente_modulo")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DocenteModulo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "docente_id", nullable = false)
    private Docente docente;

    // No cascade sul modulo — è riutilizzabile tra edizioni
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "modulo_id", nullable = false)
    private Modulo modulo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "edizione_id", nullable = false)
    private Edizione edizione;

    @Column(nullable = false)
    private Integer oreAssegnate;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof DocenteModulo that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
