package it.its_register.backend.repository;

import it.its_register.backend.model.Azienda;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Accesso ai dati per le {@link Azienda} ospitanti.
 */
@Repository
public interface AziendaRepository extends JpaRepository<Azienda, Long> {

    @Query("SELECT COUNT(a) > 0 FROM Azienda a WHERE a.pIva = :pIva")
    boolean existsByPIva(@Param("pIva") String pIva);
}
