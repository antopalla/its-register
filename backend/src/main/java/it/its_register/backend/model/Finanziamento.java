package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

/**
 * Finanziamento che copre una o più edizioni del corso ITS.
 * <p>
 * I dati contabili (importo, ente, codice bando) devono essere preservati
 * anche dopo la conclusione delle edizioni finanziate — no cascade.
 * </p>
 */
@Entity
@Table(name = "finanziamento")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Finanziamento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String codiceBando;

    @Column(nullable = false)
    private Integer anno;

    @Column(precision = 12, scale = 2)
    private BigDecimal importo;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private EnteFinanziamento ente;

    @Column(columnDefinition = "TEXT")
    private String descrizione;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Finanziamento that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
