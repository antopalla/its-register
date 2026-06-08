package it.its_register.backend.repository;

import it.its_register.backend.model.Edizione;
import it.its_register.backend.model.StatoEdizione;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per le {@link Edizione} del corso.
 */
@Repository
public interface EdizioneRepository extends JpaRepository<Edizione, Long> {

    /**
     * Carica un'edizione con il suo {@link it.its_register.backend.model.Finanziamento}
     * in un'unica query JOIN FETCH — evita lazy-load del finanziamento fuori sessione.
     *
     * @param id l'ID dell'edizione
     * @return edizione con finanziamento già inizializzato
     */
    @Query("SELECT e FROM Edizione e LEFT JOIN FETCH e.finanziamento WHERE e.id = :id")
    Optional<Edizione> findByIdWithFinanziamento(@Param("id") Long id);

    /**
     * Restituisce le edizioni filtrate per stato.
     * Usata da {@code LezioneServiceImpl.statisticheLezioni} per evitare il full table scan.
     *
     * @param stato lo stato da filtrare (es. {@link StatoEdizione#ATTIVA})
     * @return lista delle edizioni con lo stato indicato
     */
    List<Edizione> findByStato(StatoEdizione stato);
}
