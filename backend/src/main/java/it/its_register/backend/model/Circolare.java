package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Comunicazione ufficiale pubblicata da un amministratore o tutor
 * verso uno o più destinatari configurabili.
 * <p>
 * La logica di risoluzione dei destinatari finali (da CircolareDestinatario
 * ai singoli Utente) è nel {@code CircolareService}.
 * La pubblicazione genera un {@code CircolarePublicataEvent}.
 * CASCADE DELETE su CircolareDestinatario.
 * </p>
 */
@Entity
@Table(name = "circolare")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Circolare {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String titolo;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String corpo;

    @Column(nullable = false)
    private LocalDateTime dataPubblicazione;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Priorita priorita;

    // No cascade sull'autore: la circolare deve sopravvivere all'utente
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "autore_id", nullable = false)
    private Utente autore;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "edizione_id")
    private Edizione edizione;

    @OneToMany(mappedBy = "circolare", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<CircolareDestinatario> destinatari = new ArrayList<>();

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Circolare that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
