package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Documento caricato nel sistema — materiale didattico di una lezione
 * oppure allegato a un modulo (es. dispense, slide).
 * <p>
 * Esattamente una delle due FK (lezione, modulo) deve essere non-null:
 * questo vincolo è garantito a livello applicativo nel {@code DocumentoService}.
 * </p>
 * <p>
 * Upload asincrono con scrittura atomica: il file viene scritto su percorso
 * temporaneo (.tmp) e rinominato solo al completamento, così nessun thread
 * può leggere un file a metà scrittura.
 * </p>
 */
@Entity
@Table(name = "documento")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Documento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String nome;

    @Column(nullable = true)
    private String path;

    private String mimeType;
    private Long dimensione;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoDocumento stato;

    // Nullable: il documento appartiene a una lezione OPPURE a un modulo
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "lezione_id")
    private Lezione lezione;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "modulo_id")
    private Modulo modulo;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Documento that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
