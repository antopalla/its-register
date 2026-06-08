package it.its_register.backend.repository;

import it.its_register.backend.model.Documento;
import it.its_register.backend.model.StatoDocumento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per i {@link Documento} caricati nel sistema.
 */
@Repository
public interface DocumentoRepository extends JpaRepository<Documento, Long> {

    List<Documento> findByLezioneId(Long lezioneId);

    List<Documento> findByLezioneIdAndStato(Long lezioneId, StatoDocumento stato);

    List<Documento> findByModuloId(Long moduloId);

    @Query("""
            SELECT d
            FROM Documento d
            LEFT JOIN FETCH d.lezione
            LEFT JOIN FETCH d.modulo
            WHERE d.id = :id
            """)
    Optional<Documento> findByIdWithAccessContext(@Param("id") Long id);
}
