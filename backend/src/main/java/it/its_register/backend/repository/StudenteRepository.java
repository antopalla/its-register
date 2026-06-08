package it.its_register.backend.repository;

import it.its_register.backend.model.Studente;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per gli {@link Studente}.
 */
@Repository
public interface StudenteRepository extends JpaRepository<Studente, Long> {

    /**
     * Restituisce gli studenti attivi iscritti a una specifica edizione.
     * Usato per le notifiche di gruppo e per il calcolo delle presenze.
     */
    @Query("SELECT s FROM Studente s JOIN s.iscrizioni i " +
           "WHERE i.edizione.id = :edizioneId AND s.attivo = true " +
           "AND i.stato = it.its_register.backend.model.StatoIscrizione.ATTIVA")
    List<Studente> findAttiviByEdizioneId(@Param("edizioneId") Long edizioneId);
}
