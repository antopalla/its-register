package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.util.ArrayList;
import java.util.List;

/**
 * Istanza specifica di un corso in un anno accademico, con finanziamento,
 * studenti e docenti associati.
 * <p>
 * CASCADE DELETE su IscrizioneEdizione, DocenteModulo, Lezione e Circolare:
 * senza edizione queste entità figlie non hanno senso d'essere.
 * </p>
 */
@Entity
@Table(name = "edizione")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Edizione {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String nome;

    @Column(nullable = false)
    private String annoAccademico;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoEdizione stato;

    // No cascade: un finanziamento può coprire più edizioni
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "finanziamento_id")
    private Finanziamento finanziamento;

    @OneToMany(mappedBy = "edizione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<IscrizioneEdizione> iscrizioni = new ArrayList<>();

    @OneToMany(mappedBy = "edizione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<DocenteModulo> docentiModuli = new ArrayList<>();

    @OneToMany(mappedBy = "edizione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<Lezione> lezioni = new ArrayList<>();

    @OneToMany(mappedBy = "edizione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<Circolare> circolari = new ArrayList<>();

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Edizione that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
