package it.its_register.backend.repository;

import it.its_register.backend.model.PasswordResetRequest;
import it.its_register.backend.model.StatoReset;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per le {@link PasswordResetRequest}.
 */
@Repository
public interface PasswordResetRequestRepository extends JpaRepository<PasswordResetRequest, Long> {

    /** Richieste aperte ordinate per data — usate dal pannello segreteria. */
    List<PasswordResetRequest> findByStatoOrderByDataRichiestaAsc(StatoReset stato);

    List<PasswordResetRequest> findByUtenteId(Long utenteId);
}
