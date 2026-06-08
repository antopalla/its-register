package it.its_register.backend.repository;

import it.its_register.backend.model.Lezione;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

/**
 * Accesso ai dati per le {@link Lezione}.
 */
@Repository
public interface LezioneRepository extends JpaRepository<Lezione, Long> {

    List<Lezione> findByEdizioneId(Long edizioneId);

    List<Lezione> findByModuloId(Long moduloId);

    List<Lezione> findByModuloIdAndEdizioneId(Long moduloId, Long edizioneId);

    /**
     * Trova le lezioni non ancora notificate che iniziano entro l'intervallo indicato.
     * Usata dallo scheduler {@code LezionImminenteScheduler} ogni ora per trovare
     * le lezioni che inizieranno entro un'ora e non hanno ancora ricevuto la notifica.
     */
    @Query("SELECT l FROM Lezione l " +
           "WHERE l.data = :oggi " +
           "AND l.orarioInizio >= :oraInizio " +
           "AND l.orarioInizio <= :oraFine " +
           "AND l.notificaInviata = false " +
           "AND l.statoEnum = it.its_register.backend.model.StatoLezioneEnum.PIANIFICATA")
    List<Lezione> findLezioniImminenti(
            @Param("oggi") LocalDate oggi,
            @Param("oraInizio") LocalTime oraInizio,
            @Param("oraFine") LocalTime oraFine);

    /**
     * Recupera tutte le lezioni per un insieme di edizioni in una sola query.
     * Usato da LezioneServiceImpl.mie() per il caso DOCENTE.
     *
     * @param edizioneIds lista di ID edizione
     * @return tutte le lezioni delle edizioni indicate
     */
    List<Lezione> findByEdizioneIdIn(List<Long> edizioneIds);

    @Query("""
            SELECT DISTINCT l
            FROM Lezione l
            JOIN DocenteModulo dm
              ON dm.modulo.id = l.modulo.id
             AND dm.edizione.id = l.edizione.id
            WHERE dm.docente.id = :docenteId
            ORDER BY l.data, l.orarioInizio
            """)
    List<Lezione> findScopedByDocenteId(@Param("docenteId") Long docenteId);

    /**
     * Controlla se esiste una lezione nella stessa edizione e giorno con orario sovrapposto.
     * Usato da {@code LezioneServiceImpl.crea()} per prevenire sovrapposizioni.
     */
    @Query("""
            SELECT COUNT(l) > 0
            FROM Lezione l
            WHERE l.edizione.id = :edizioneId
              AND l.data = :data
              AND l.orarioInizio < :orarioFine
              AND l.orarioFine > :orarioInizio
            """)
    boolean existsOverlap(
            @Param("edizioneId") Long edizioneId,
            @Param("data") java.time.LocalDate data,
            @Param("orarioInizio") java.time.LocalTime orarioInizio,
            @Param("orarioFine") java.time.LocalTime orarioFine);

    /**
     * Come {@link #existsOverlap} ma esclude la lezione corrente (per aggiornamenti).
     */
    @Query("""
            SELECT COUNT(l) > 0
            FROM Lezione l
            WHERE l.edizione.id = :edizioneId
              AND l.data = :data
              AND l.orarioInizio < :orarioFine
              AND l.orarioFine > :orarioInizio
              AND l.id <> :excludeId
            """)
    boolean existsOverlapExcluding(
            @Param("edizioneId") Long edizioneId,
            @Param("data") java.time.LocalDate data,
            @Param("orarioInizio") java.time.LocalTime orarioInizio,
            @Param("orarioFine") java.time.LocalTime orarioFine,
            @Param("excludeId") Long excludeId);
}
