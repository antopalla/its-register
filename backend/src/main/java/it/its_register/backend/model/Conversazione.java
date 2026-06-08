package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Conversazione di chat tra due o più utenti.
 * <p>
 * Tipo DIRETTA: tra due utenti specifici, creata al primo messaggio o esplicitamente.
 * Tipo GRUPPO: con nome, più partecipanti, creata da Admin/Tutor/TutorAziendale.
 * Gli studenti partecipano ai gruppi ma non li creano.
 * CASCADE DELETE su partecipanti e messaggi.
 * </p>
 */
@Entity
@Table(name = "conversazione")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Conversazione {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TipoConversazione tipo;

    /** Presente solo per i gruppi — null per le conversazioni dirette. */
    private String nome;

    @Column(nullable = false)
    private LocalDateTime dataCreazione;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "creatore_id", nullable = false)
    private Utente creatore;

    @OneToMany(mappedBy = "conversazione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<ConversazionePartecipante> partecipanti = new ArrayList<>();

    @OneToMany(mappedBy = "conversazione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<Messaggio> messaggi = new ArrayList<>();

    @PrePersist
    protected void onCreate() {
        if (dataCreazione == null) dataCreazione = LocalDateTime.now();
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Conversazione that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
