package it.its_register.backend.repository;

import it.its_register.backend.model.CircolareDestinatario;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per i {@link CircolareDestinatario}.
 */
@Repository
public interface CircolareDestinatarioRepository extends JpaRepository<CircolareDestinatario, Long> {

    List<CircolareDestinatario> findByCircolareId(Long circolareId);
}
