package it.its_register.backend.repository;

import it.its_register.backend.model.Conversazione;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per le {@link Conversazione}.
 */
@Repository
public interface ConversazioneRepository extends JpaRepository<Conversazione, Long> {

    /**
     * Restituisce tutte le conversazioni a cui partecipa un utente,
     * con creatore e partecipanti già inizializzati (JOIN FETCH) —
     * evita LazyInitializationException fuori sessione.
     *
     * @param utenteId l'ID dell'utente di cui recuperare le conversazioni
     * @return lista di {@link Conversazione} con {@code creatore} e {@code partecipanti.utente} inizializzati
     */
    @Query("SELECT DISTINCT c FROM Conversazione c " +
           "JOIN FETCH c.creatore " +
           "JOIN FETCH c.partecipanti p " +
           "JOIN FETCH p.utente " +
           "WHERE EXISTS (SELECT p2 FROM c.partecipanti p2 WHERE p2.utente.id = :utenteId AND p2.dataUscita IS NULL)")
    List<Conversazione> findByPartecipanteUtenteIdFetch(@Param("utenteId") Long utenteId);

    /**
     * Cerca una conversazione diretta esistente tra due utenti specifici.
     * Evita di creare duplicati quando il client richiede una chat diretta.
     */
    @Query("SELECT c FROM Conversazione c " +
           "WHERE c.tipo = it.its_register.backend.model.TipoConversazione.DIRETTA " +
           "AND EXISTS (SELECT p1 FROM c.partecipanti p1 WHERE p1.utente.id = :utente1Id) " +
           "AND EXISTS (SELECT p2 FROM c.partecipanti p2 WHERE p2.utente.id = :utente2Id)")
    Optional<Conversazione> findDirettaTra(
            @Param("utente1Id") Long utente1Id,
            @Param("utente2Id") Long utente2Id);
}
