package it.its_register.backend.repository;

import it.its_register.backend.model.JobLog;
import it.its_register.backend.model.TipoJobLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;

/**
 * Accesso ai dati per il {@link JobLog} anti-duplicato degli scheduler.
 * <p>
 * Prima di eseguire un job, lo scheduler controlla se esiste già un record
 * per oggi: {@code existsByTipoJobAndDataEsecuzione(tipo, LocalDate.now())}.
 * Se sì, salta l'esecuzione.
 * </p>
 */
@Repository
public interface JobLogRepository extends JpaRepository<JobLog, Long> {

    boolean existsByTipoJobAndDataEsecuzione(TipoJobLog tipoJob, LocalDate dataEsecuzione);

    /**
     * Controlla se è già stata inviata la notifica soglia-assenze per questo studente oggi.
     * Granularità per-studente — diversa dal check job-level senza studenteId.
     *
     * @param tipoJob       il tipo di job da controllare
     * @param studenteId    l'ID dello studente
     * @param dataEsecuzione la data di esecuzione (tipicamente {@code LocalDate.now()})
     * @return {@code true} se esiste già un record per questo studente in questa data
     */
    boolean existsByTipoJobAndStudenteIdAndDataEsecuzione(TipoJobLog tipoJob, Long studenteId, LocalDate dataEsecuzione);
}
