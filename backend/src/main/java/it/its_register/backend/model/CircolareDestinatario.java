package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Definisce un gruppo di destinatari per una circolare.
 * <p>
 * Il tipo determina come risolvere i destinatari finali:
 * TUTTI = tutti gli utenti attivi, EDIZIONE = iscritti a un'edizione,
 * RUOLO = utenti con un certo ruolo, UTENTE = un singolo utente.
 * Una circolare può avere più destinatari di tipi diversi.
 * CASCADE DELETE con Circolare.
 * </p>
 */
@Entity
@Table(name = "circolare_destinatario")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CircolareDestinatario {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TipoDestinatario tipo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "circolare_id", nullable = false)
    private Circolare circolare;

    /** Popolato quando tipo = EDIZIONE. */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "edizione_id")
    private Edizione edizione;

    /** Popolato quando tipo = RUOLO — valore dell'enum Ruolo come stringa. */
    private String ruolo;

    /** Popolato quando tipo = UTENTE. */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "utente_id")
    private Utente utente;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof CircolareDestinatario that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
