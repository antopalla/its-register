package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Tabella di join con attributi tra {@link Conversazione} e {@link Utente}.
 * <p>
 * Tiene traccia del ruolo del partecipante nel gruppo (MEMBRO o ADMIN_GRUPPO)
 * e della storicità di ingresso e uscita.
 * CASCADE DELETE con Conversazione. No cascade sull'Utente.
 * </p>
 */
@Entity
@Table(name = "conversazione_partecipante")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ConversazionePartecipante {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "conversazione_id", nullable = false)
    private Conversazione conversazione;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "utente_id", nullable = false)
    private Utente utente;

    @Column(nullable = false)
    private LocalDateTime dataIngresso;

    /** Popolato quando il partecipante lascia il gruppo. */
    private LocalDateTime dataUscita;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private RuoloPartecipante ruolo;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof ConversazionePartecipante that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
