package it.its_register.backend.repository;

import it.its_register.backend.model.DiarioBordo;
import it.its_register.backend.model.StatoDiarioBordo;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

/**
 * Accesso ai dati per le voci del {@link DiarioBordo}.
 */
@Repository
public interface DiarioBordoRepository extends JpaRepository<DiarioBordo, Long> {

    List<DiarioBordo> findByStageId(Long stageId);

    boolean existsByStageIdAndData(Long stageId, LocalDate data);

    long countByStageIdAndStato(Long stageId, StatoDiarioBordo stato);

    @Query("SELECT COUNT(d) FROM DiarioBordo d " +
           "WHERE d.stage.tutorAziendale.id = :tutorAziendaleId " +
           "AND d.stato = :stato")
    long countByTutorAziendaleAndStato(
            @Param("tutorAziendaleId") Long tutorAziendaleId,
            @Param("stato") StatoDiarioBordo stato);

    @Query("SELECT d FROM DiarioBordo d " +
           "WHERE d.stage.id = :stageId " +
           "ORDER BY CASE WHEN d.stato = it.its_register.backend.model.StatoDiarioBordo.INVIATO THEN 0 ELSE 1 END, " +
           "d.data DESC, d.id DESC")
    List<DiarioBordo> findByStageIdOrderByPendingFirst(@Param("stageId") Long stageId);

    java.util.Optional<DiarioBordo> findFirstByStageIdOrderByDataDescIdDesc(Long stageId);
}
