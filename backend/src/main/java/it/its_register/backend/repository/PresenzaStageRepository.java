package it.its_register.backend.repository;

import it.its_register.backend.model.PresenzaStage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per le {@link PresenzaStage}.
 */
@Repository
public interface PresenzaStageRepository extends JpaRepository<PresenzaStage, Long> {

    List<PresenzaStage> findByStageId(Long stageId);

    Optional<PresenzaStage> findByStageIdAndData(Long stageId, LocalDate data);

    boolean existsByStageIdAndData(Long stageId, LocalDate data);

    Optional<PresenzaStage> findFirstByStageIdOrderByDataDescIdDesc(Long stageId);

    List<PresenzaStage> findByStageIdOrderByDataDescIdDesc(Long stageId);
}
