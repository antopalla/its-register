package it.its_register.backend.repository;

import it.its_register.backend.model.ExportJob;
import it.its_register.backend.model.StatoExport;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per i job di export asincrono {@link ExportJob}.
 * L'id è String (UUID generato lato app), non Long.
 */
@Repository
public interface ExportJobRepository extends JpaRepository<ExportJob, String> {

    List<ExportJob> findByRichiedenteIdAndStato(Long richiedenteId, StatoExport stato);
}
