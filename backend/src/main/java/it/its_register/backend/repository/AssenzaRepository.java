package it.its_register.backend.repository;

import it.its_register.backend.model.Assenza;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per le {@link Assenza}.
 * <p>
 * Contiene la query JPQL aggregata per il calcolo del monte ore assenze
 * per studente, usata per le statistiche, il trigger soglia assenze
 * e l'export siciliafse1420 (PRD §6.3).
 * </p>
 */
@Repository
public interface AssenzaRepository extends JpaRepository<Assenza, Long> {

    List<Assenza> findByLezioneId(Long lezioneId);

    /**
     * Recupera tutte le assenze per un insieme di lezioni in una sola query.
     * Usato da PresenzaServiceImpl.aggregaPerMese per evitare N+1.
     *
     * @param lezioneIds lista degli id delle lezioni da interrogare
     * @return tutte le assenze relative alle lezioni indicate
     */
    List<Assenza> findByLezioneIdIn(List<Long> lezioneIds);

    List<Assenza> findByStudenteId(Long studenteId);

    List<Assenza> findByStudenteIdAndLezioneEdizioneId(Long studenteId, Long edizioneId);

    /**
     * Calcola le ore di assenza per lezione per un singolo studente in un'edizione.
     * Usata da LezioneServiceImpl.mie() per arricchire LezioneResponse.oreAssenzaPersonale.
     * <p>
     * Proietta direttamente (lezioneId, oreAssenza) per evitare il caricamento lazy
     * dell'entità Lezione (no N+1). Usa HQL hour/minute/second — portabile.
     * </p>
     *
     * @param studenteId id dello studente autenticato
     * @param edizioneId id dell'edizione attiva
     * @return lista di [Long lezioneId, Double oreAssenza] per ogni lezione con assenze
     */
    @Query("SELECT a.lezione.id, " +
           "SUM((hour(a.orarioFine) * 3600 + minute(a.orarioFine) * 60 + second(a.orarioFine) " +
           "   - hour(a.orarioInizio) * 3600 - minute(a.orarioInizio) * 60 - second(a.orarioInizio)) / 3600.0) " +
           "FROM Assenza a " +
           "WHERE a.studente.id = :studenteId " +
           "AND a.lezione.edizione.id = :edizioneId " +
           "GROUP BY a.lezione.id")
    List<Object[]> calcolaOrePerLezioneStudente(
            @Param("studenteId") Long studenteId,
            @Param("edizioneId") Long edizioneId);

    /**
     * Calcola il monte ore assenze per ogni studente di un'edizione.
     * Restituisce solo gli studenti che superano la soglia indicata.
     * <p>
     * La formula usa EXTRACT EPOCH per ottenere secondi dalla differenza
     * tra orarioFine e orarioInizio, poi divide per 3600 per avere ore.
     * Questa sintassi è specifica di PostgreSQL — mai usare H2 nei test.
     * </p>
     *
     * @param edizioneId id dell'edizione da analizzare
     * @param soglia     soglia in ore oltre la quale lo studente è a rischio
     * @return lista di array Object[] con [Studente, Double oreAssenzaTotali]
     */
    @Query("SELECT a.studente, " +
           "SUM((hour(a.orarioFine) * 3600 + minute(a.orarioFine) * 60 + second(a.orarioFine) " +
           "   - hour(a.orarioInizio) * 3600 - minute(a.orarioInizio) * 60 - second(a.orarioInizio)) / 3600.0) " +
           "FROM Assenza a " +
           "JOIN a.studente s " +
           "JOIN s.iscrizioni i " +
           "WHERE i.edizione.id = :edizioneId " +
           "AND i.stato = it.its_register.backend.model.StatoIscrizione.ATTIVA " +
           "GROUP BY a.studente " +
           "HAVING SUM((hour(a.orarioFine) * 3600 + minute(a.orarioFine) * 60 + second(a.orarioFine) " +
           "          - hour(a.orarioInizio) * 3600 - minute(a.orarioInizio) * 60 - second(a.orarioInizio)) / 3600.0) > :soglia")
    List<Object[]> findStudentiOltreSoglia(
            @Param("edizioneId") Long edizioneId,
            @Param("soglia") double soglia);

    /**
     * Calcola il totale ore assenza di un singolo studente in un'edizione.
     * Usata dall'evento AssenzaRegistrata per controllare la soglia in tempo reale.
     * Usa hour/minute/second di HQL 6 — portabile su tutti i DB supportati da Hibernate.
     */
    @Query("SELECT COALESCE(SUM((hour(a.orarioFine) * 3600 + minute(a.orarioFine) * 60 + second(a.orarioFine) " +
           "                   - hour(a.orarioInizio) * 3600 - minute(a.orarioInizio) * 60 - second(a.orarioInizio)) / 3600.0), 0.0) " +
           "FROM Assenza a " +
           "JOIN a.studente s " +
           "JOIN s.iscrizioni i " +
           "WHERE a.studente.id = :studenteId " +
           "AND i.edizione.id = :edizioneId " +
           "AND i.stato = it.its_register.backend.model.StatoIscrizione.ATTIVA")
    double calcolaOreTotaliStudente(
            @Param("studenteId") Long studenteId,
            @Param("edizioneId") Long edizioneId);
}
