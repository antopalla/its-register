package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Singolo messaggio inviato in una conversazione.
 * <p>
 * Il DB è la fonte di verità per tutti i messaggi: ogni messaggio viene
 * sempre persistito al momento dell'invio, indipendentemente dallo stato
 * di connessione del destinatario. Il WebSocket serve solo per il delivery live.
 * CASCADE DELETE con Conversazione. No cascade sul mittente.
 * </p>
 */
@Entity
@Table(name = "messaggio")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Messaggio {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String testo;

    @Column(nullable = false)
    private LocalDateTime timestamp;

    @Column(nullable = false)
    @Builder.Default
    private boolean letto = false;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "conversazione_id", nullable = false)
    private Conversazione conversazione;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "mittente_id", nullable = false)
    private Utente mittente;

    @PrePersist
    protected void onCreate() {
        if (timestamp == null) timestamp = LocalDateTime.now();
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Messaggio that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
