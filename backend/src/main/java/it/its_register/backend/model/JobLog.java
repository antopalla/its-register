package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;

/**
 * Registro delle esecuzioni giornaliere degli scheduler periodici.
 * <p>
 * Prima di inviare notifiche, ogni scheduler controlla se esiste già
 * un record per il tipo job e la data di oggi. Se sì, l'esecuzione
 * viene saltata — questo previene invii duplicati in caso di restart
 * del server o deploy su più istanze.
 * Index su (tipoJob, dataEsecuzione) per la query di controllo anti-duplicato.
 * </p>
 */
@Entity
@Table(name = "job_log",
        indexes = @Index(name = "idx_job_log_tipo_data", columnList = "tipo_job, data_esecuzione"))
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JobLog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(name = "tipo_job", nullable = false)
    private TipoJobLog tipoJob;

    @Column(name = "data_esecuzione", nullable = false)
    private LocalDate dataEsecuzione;

    /**
     * ID dello studente — valorizzato solo per job SOGLIA_ASSENZE_SUPERATA registrati
     * dall'event listener (granularità per-studente). Null per job a granularità giornaliera.
     */
    @Column(name = "studente_id")
    private Long studenteId;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof JobLog that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
