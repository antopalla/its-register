package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Modulo didattico riutilizzabile tra più edizioni del corso.
 * <p>
 * Un modulo definisce il contenuto e le ore previste; la sua assegnazione
 * a un docente e a un'edizione specifica avviene tramite {@link DocenteModulo}.
 * No cascade: il modulo sopravvive all'edizione per poter essere riusato.
 * </p>
 */
@Entity
@Table(name = "modulo")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Modulo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String nome;

    @Column(nullable = false)
    private Integer oreTotali;

    @Column(columnDefinition = "TEXT")
    private String descrizione;

    /** true se il modulo può essere associato a più edizioni diverse. */
    @Column(nullable = false)
    @Builder.Default
    private boolean riutilizzabile = true;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Modulo that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
