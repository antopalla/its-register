package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Richiesta di reset password inviata da un utente alla segreteria.
 * <p>
 * Il flusso: l'utente chiede il reset → la richiesta viene creata in stato APERTA
 * e notificata agli admin via WebSocket → la segreteria genera nuove credenziali
 * → la richiesta passa a COMPLETATA.
 * Index su (stato, dataRichiesta) per le query della segreteria
 * "mostra richieste aperte ordinate per data".
 * CASCADE DELETE con Utente.
 * </p>
 */
@Entity
@Table(name = "password_reset_request",
        indexes = @Index(name = "idx_reset_stato_data", columnList = "stato, data_richiesta"))
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PasswordResetRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "utente_id", nullable = false)
    private Utente utente;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoReset stato;

    @Column(nullable = false)
    private LocalDateTime dataRichiesta;

    /** Popolata quando la segreteria completa il reset. */
    private LocalDateTime dataCompletamento;

    /** Id dell'admin che ha gestito la richiesta — nullable finché APERTA. */
    private Long adminId;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof PasswordResetRequest that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
