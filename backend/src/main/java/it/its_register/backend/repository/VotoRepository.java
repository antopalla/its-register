package it.its_register.backend.repository;

import it.its_register.backend.model.Voto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per i {@link Voto}.
 */
@Repository
public interface VotoRepository extends JpaRepository<Voto, Long> {

    List<Voto> findByStudenteId(Long studenteId);

    List<Voto> findByModuloId(Long moduloId);

    List<Voto> findByStudenteIdAndModuloId(Long studenteId, Long moduloId);

    /**
     * Carica i voti di un modulo con JOIN FETCH sullo studente per evitare
     * LazyInitializationException durante la generazione del documento PDF.
     */
    @Query("SELECT v FROM Voto v JOIN FETCH v.studente WHERE v.modulo.id = :moduloId")
    List<Voto> findByModuloIdWithStudente(@Param("moduloId") Long moduloId);

    @Query("""
            SELECT DISTINCT v
            FROM Voto v
            JOIN IscrizioneEdizione ie
              ON ie.studente.id = v.studente.id
            JOIN DocenteModulo dm
              ON dm.modulo.id = v.modulo.id
             AND dm.edizione.id = ie.edizione.id
            WHERE v.studente.id = :studenteId
              AND dm.docente.id = :docenteId
            """)
    List<Voto> findVisibleByStudenteIdAndDocenteId(
            @Param("studenteId") Long studenteId,
            @Param("docenteId") Long docenteId);
}
