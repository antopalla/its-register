package it.its_register.backend.repository;

import it.its_register.backend.model.Modulo;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Accesso ai dati per i {@link Modulo} didattici.
 */
@Repository
public interface ModuloRepository extends JpaRepository<Modulo, Long> {
}
