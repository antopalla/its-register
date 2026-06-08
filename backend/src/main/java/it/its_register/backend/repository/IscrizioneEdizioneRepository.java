package it.its_register.backend.repository;

import it.its_register.backend.model.IscrizioneEdizione;
import it.its_register.backend.model.StatoIscrizione;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Accesso ai dati per le {@link IscrizioneEdizione}.
 */
@Repository
public interface IscrizioneEdizioneRepository extends JpaRepository<IscrizioneEdizione, Long> {

    /** Iscrizione attiva di uno studente — utile per verificare che sia iscritto prima di operare. */
    Optional<IscrizioneEdizione> findByStudenteIdAndStato(Long studenteId, StatoIscrizione stato);

    List<IscrizioneEdizione> findByEdizioneId(Long edizioneId);

    List<IscrizioneEdizione> findByStudenteId(Long studenteId);

    /**
     * Restituisce le iscrizioni filtrate per stato.
     * Usata da NotificaServiceImpl.verificaSogliaAssenze per evitare il full table scan.
     *
     * @param stato lo stato da filtrare (es. {@link it.its_register.backend.model.StatoIscrizione#ATTIVA})
     * @return lista di iscrizioni con lo stato indicato
     */
    List<IscrizioneEdizione> findByStato(StatoIscrizione stato);

    /**
     * Verifica l'esistenza di un'iscrizione per uno studente in un'edizione specifica,
     * indipendentemente dallo stato. Usato in VotoServiceImpl per il controllo di enrollment.
     *
     * @param studenteId  l'ID dello studente
     * @param edizioneId  l'ID dell'edizione
     * @return true se esiste almeno un'iscrizione per lo studente nell'edizione indicata
     */
    boolean existsByStudenteIdAndEdizioneId(Long studenteId, Long edizioneId);
}
