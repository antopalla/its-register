package it.its_register.backend.repository;

import it.its_register.backend.model.DocenteModulo;
import it.its_register.backend.model.Modulo;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per le assegnazioni {@link DocenteModulo}.
 */
@Repository
public interface DocenteModuloRepository extends JpaRepository<DocenteModulo, Long> {

    List<DocenteModulo> findByEdizioneId(Long edizioneId);

    /**
     * Carica le assegnazioni docente-modulo per l'edizione con JOIN FETCH su {@code docente}
     * e {@code modulo}, evitando lazy-load proxy fuori sessione nel thread asincrono di export.
     *
     * @param edizioneId l'ID dell'edizione
     * @return lista di {@link DocenteModulo} con {@code docente} e {@code modulo} inizializzati
     */
    @Query("SELECT dm FROM DocenteModulo dm JOIN FETCH dm.docente JOIN FETCH dm.modulo WHERE dm.edizione.id = :edizioneId")
    List<DocenteModulo> findByEdizioneIdWithDocentiAndModuli(@Param("edizioneId") Long edizioneId);

    Optional<DocenteModulo> findByEdizioneIdAndDocenteId(Long edizioneId, Long docenteId);

    /**
     * Trova un'assegnazione per ID e ID edizione — usato per aggiornare ore_assegnate
     * con scoping di sicurezza sull'edizione.
     *
     * @param id        l'ID dell'assegnazione
     * @param edizioneId l'ID dell'edizione di appartenenza
     * @return l'assegnazione se esiste nell'edizione indicata
     */
    Optional<DocenteModulo> findByIdAndEdizioneId(Long id, Long edizioneId);

    List<DocenteModulo> findByDocenteId(Long docenteId);

    List<DocenteModulo> findByModuloId(Long moduloId);

    boolean existsByDocenteIdAndModuloId(Long docenteId, Long moduloId);

    boolean existsByDocenteIdAndModuloIdAndEdizioneId(Long docenteId, Long moduloId, Long edizioneId);

    boolean existsByEdizioneIdAndModuloId(Long edizioneId, Long moduloId);

    @Query("SELECT dm.modulo FROM DocenteModulo dm WHERE dm.edizione.id = :edizioneId")
    List<Modulo> findModuliByEdizioneId(@Param("edizioneId") Long edizioneId);

    @Query("""
            SELECT DISTINCT dm.modulo
            FROM DocenteModulo dm
            WHERE dm.edizione.id = :edizioneId
              AND dm.docente.id = :docenteId
            """)
    List<Modulo> findModuliByEdizioneIdAndDocenteId(
            @Param("edizioneId") Long edizioneId,
            @Param("docenteId") Long docenteId);

    @Query("""
            SELECT DISTINCT dm.edizione.id
            FROM DocenteModulo dm
            WHERE dm.docente.id = :docenteId
              AND dm.modulo.id = :moduloId
            """)
    List<Long> findEdizioneIdsByDocenteIdAndModuloId(
            @Param("docenteId") Long docenteId,
            @Param("moduloId") Long moduloId);

    /**
     * Elimina tutte le assegnazioni docente-modulo per il modulo indicato.
     * Usato dalla cancellazione in cascata nel {@code ModuloServiceImpl}.
     */
    void deleteByModuloId(Long moduloId);
}
