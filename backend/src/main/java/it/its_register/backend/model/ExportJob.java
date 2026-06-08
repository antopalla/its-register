package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Traccia stato e risultato di un'operazione di export asincrona.
 * <p>
 * L'id è un UUID generato lato applicazione (non auto-increment) per
 * poter costruire il jobId prima del salvataggio su DB.
 * {@code @Version} per ottimistic lock: in ambienti multi-istanza due worker
 * non possono aggiornare lo stesso job contemporaneamente.
 * </p>
 *
 * @see it.its_register.backend.pattern.command.ExportCommand
 */
@Entity
@Table(name = "export_job")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ExportJob {

    /** UUID generato lato app — consente di restituire il jobId prima del flush. */
    @Id
    private String id;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TipoExport tipo;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatoExport stato;

    /** Path del file prodotto — popolato solo quando stato = DONE. */
    private String pathFile;

    /** Messaggio di errore — popolato solo quando stato = ERROR. */
    @Column(columnDefinition = "TEXT")
    private String errore;

    @Column(nullable = false)
    private LocalDateTime dataRichiesta;

    private LocalDateTime dataCompletamento;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "richiedente_id", nullable = false)
    private Utente richiedente;

    /** Ottimistic lock: evita aggiornamenti concorrenti in ambienti multi-istanza. */
    @Version
    private Long version;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof ExportJob that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
