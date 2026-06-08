package it.its_register.backend.repository;

import it.its_register.backend.model.Stage;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per gli {@link Stage}.
 */
@Repository
public interface StageRepository extends JpaRepository<Stage, Long> {

    @EntityGraph(attributePaths = {"presenze"})
    List<Stage> findByStudenteId(Long studenteId);

    @EntityGraph(attributePaths = {"presenze"})
    List<Stage> findByTutorAziendaleId(Long tutorAziendaleId);

    Optional<Stage> findByIdAndTutorAziendaleId(Long id, Long tutorAziendaleId);

    Optional<Stage> findByIdAndStudenteIdAndStato(
            Long id,
            Long studenteId,
            it.its_register.backend.model.StatoStage stato);

    Optional<Stage> findByStudenteIdAndStato(
            Long studenteId,
            it.its_register.backend.model.StatoStage stato);

    /**
     * Trova gli studenti con stage attivo che non hanno ancora inserito
     * una voce nel diario di bordo per la data indicata.
     * Usata dallo scheduler {@code DiarioDaCompilareScheduler}.
     */
    @Query("SELECT s.studente FROM Stage s " +
           "WHERE s.stato = it.its_register.backend.model.StatoStage.ATTIVO " +
           "AND NOT EXISTS (" +
           "    SELECT d FROM DiarioBordo d " +
           "    WHERE d.stage = s AND d.data = :data" +
           ")")
    List<it.its_register.backend.model.Studente> findStudentiAttiviSenzaDiarioInData(
            @Param("data") LocalDate data);

    /**
     * Restituisce tutti gli stage associati a una determinata azienda.
     *
     * @param aziendaId l'ID dell'azienda
     * @return lista stage per l'azienda
     */
    List<Stage> findByAziendaId(Long aziendaId);

    @Query("SELECT COUNT(s) FROM Stage s " +
           "WHERE s.tutorAziendale.id = :tutorAziendaleId " +
           "AND s.stato = it.its_register.backend.model.StatoStage.ATTIVO " +
           "AND NOT EXISTS (" +
           "    SELECT p FROM PresenzaStage p " +
           "    WHERE p.stage = s AND p.data = :data" +
           ")")
    long countStageAttiviSenzaFirmaPerTutorAziendale(
            @Param("tutorAziendaleId") Long tutorAziendaleId,
            @Param("data") LocalDate data);
}
