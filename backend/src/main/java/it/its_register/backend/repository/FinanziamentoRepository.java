package it.its_register.backend.repository;

import it.its_register.backend.model.Finanziamento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Accesso ai dati per i {@link Finanziamento}.
 */
@Repository
public interface FinanziamentoRepository extends JpaRepository<Finanziamento, Long> {

    boolean existsByCodiceBando(String codiceBando);
}
