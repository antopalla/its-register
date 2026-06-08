package it.its_register.backend.repository;

import it.its_register.backend.model.Messaggio;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per i {@link Messaggio} della chat.
 */
@Repository
public interface MessaggioRepository extends JpaRepository<Messaggio, Long> {

    /** Lista paginata per la visualizzazione della cronologia. */
    Page<Messaggio> findByConversazioneIdOrderByTimestampDesc(Long conversazioneId, Pageable pageable);

    /**
     * Messaggi successivi a un id dato — usato al reconnect del client
     * per recuperare i messaggi persi durante il periodo offline.
     */
    List<Messaggio> findByConversazioneIdAndIdGreaterThanOrderByTimestampAsc(
            Long conversazioneId, Long ultimoMessaggioId);

    /**
     * Lista iniziale storico — 50 messaggi più recenti, in ordine ASC (più vecchi prima).
     */
    List<Messaggio> findTop50ByConversazioneIdOrderByTimestampAsc(Long conversazioneId);

    /**
     * Restituisce l'id della conversazione e il timestamp massimo
     * per le conversazioni specificate — usato per popolare ultimoMessaggioTimestamp.
     * Il risultato è una lista di Object[] con [Long convId, LocalDateTime maxTs].
     *
     * @param ids lista di id conversazione da interrogare
     * @return lista di coppie [convId, maxTimestamp]
     */
    @Query("SELECT m.conversazione.id, MAX(m.timestamp) FROM Messaggio m " +
           "WHERE m.conversazione.id IN :ids GROUP BY m.conversazione.id")
    List<Object[]> findLatestTimestampByConversazioneIds(@Param("ids") List<Long> ids);
}
