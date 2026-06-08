package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Notifica in-app costruita tramite il builder Lombok standard.
 * <p>
 * L'entity è immutabile dopo la costruzione — nessun setter pubblico.
 * Il costruttore no-arg è package-private per Hibernate; il costruttore
 * all-args è package-private e utilizzato esclusivamente da Lombok {@code @Builder}.
 * </p>
 * <p>
 * Le notifiche vengono create da {@code NotificaApplicationEventListener}
 * (Spring Events) e dagli scheduler periodici. Il push avviene via WebSocket
 * su {@code /user/queue/notifiche}; se il client è offline la notifica
 * rimane persistita e recuperabile tramite GET /api/notifiche.
 * </p>
 *
 * @see it.its_register.backend.model.TipoNotifica
 * @see it.its_register.backend.model.Priorita
 */
@Entity
@Table(name = "notifica")
@Getter
@Builder
@NoArgsConstructor(access = AccessLevel.PACKAGE)  // solo per Hibernate
@AllArgsConstructor(access = AccessLevel.PACKAGE)  // solo per Lombok @Builder
public class Notifica {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "destinatario_id", nullable = false)
    private Utente destinatario;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TipoNotifica tipo;

    @Column(nullable = false)
    private String titolo;

    @Column(columnDefinition = "TEXT")
    private String corpo;

    @Enumerated(EnumType.STRING)
    private Priorita priorita;

    private String linkRiferimento;

    @Builder.Default
    @Column(nullable = false)
    private boolean letto = false;

    @Column(nullable = false, updatable = false)
    private LocalDateTime dataCreazione;

    @PrePersist
    protected void onCreate() {
        dataCreazione = LocalDateTime.now();
    }

    /** Segna la notifica come letta — unico setter esposto pubblicamente. */
    public void segnaLetta() {
        this.letto = true;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Notifica that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
